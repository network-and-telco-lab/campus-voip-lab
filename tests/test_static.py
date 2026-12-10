from pathlib import Path
import subprocess

ROOT = Path(__file__).parents[1]

def test_required_layout():
    required = [
        "README.md", "README.fr.md", "LICENSE", "CONTRIBUTING.md", "SECURITY.md",
        "configs/asterisk/pjsip.conf.template", "configs/asterisk/extensions.conf",
        "configs/asterisk/voicemail.conf", "configs/asterisk/rtp.conf",
        "docs/references.md", "docs/fr/technical-study.md", "docs/en/technical-study.md",
        "docs/fr/validation-report.md", "docs/en/validation-report.md",
    ]
    assert all((ROOT / item).is_file() for item in required)

def test_numbering_and_private_scope():
    dialplan = (ROOT / "configs/asterisk/extensions.conf").read_text()
    for number in ("1001", "1002", "1003", "6000", "6001", "7000"):
        assert number in dialplan
    assert "PJSIP/1001&PJSIP/1002&PJSIP/1003" in dialplan
    assert "external" not in dialplan.lower()
    assert "trunk" not in dialplan.lower()

def test_no_real_credentials_in_public_configs():
    for path in (ROOT / "configs").rglob("*"):
        if path.is_file():
            text = path.read_text()
            assert "sk-" not in text
            assert "password=" not in text or "VOICEMAIL_PIN_" in text or "password={{" in text

def test_renderer_generates_distinct_credentials(tmp_path):
    out = tmp_path / "rendered"
    result = subprocess.run(["python3", str(ROOT / "scripts/render-config.py"), "--lab-network", "192.168.56.0/24", "--output", str(out)], cwd=ROOT, check=True, capture_output=True, text=True)
    assert result.returncode == 0
    credentials = (ROOT / "local" / "credentials.env")
    # Keep the test hermetic: remove the generated local secret immediately.
    values = {}
    for line in credentials.read_text().splitlines():
        if "=" in line and not line.startswith("#"):
            k, v = line.split("=", 1); values[k] = v
    try:
        assert len({values[f"SIP_PASSWORD_{n}"] for n in ("1001", "1002", "1003")}) == 3
        assert "VOICEMAIL_PIN_1001" not in (out / "voicemail.conf").read_text()
        assert "password=" in (out / "pjsip.conf").read_text()
    finally:
        credentials.unlink(missing_ok=True)

