#!/usr/bin/env python3
import argparse, secrets
from pathlib import Path

EXTENSIONS = ("1001", "1002", "1003")

def credentials(path: Path):
    path.mkdir(parents=True, exist_ok=True)
    f = path / "credentials.env"
    values = {}
    if f.exists():
        for line in f.read_text().splitlines():
            if "=" in line and not line.startswith("#"):
                key, value = line.split("=", 1); values[key] = value
    for ext in EXTENSIONS:
        values.setdefault(f"SIP_PASSWORD_{ext}", secrets.token_urlsafe(18))
        values.setdefault(f"VOICEMAIL_PIN_{ext}", secrets.token_hex(3)[:6])
    f.write_text("# Local secrets; never commit this file.\n" + "\n".join(f"{k}={v}" for k, v in sorted(values.items())) + "\n")
    f.chmod(0o600)
    return values

def render(output: Path, values):
    output.mkdir(parents=True, exist_ok=True)
    lines = ["; Generated locally; do not commit.", "[global]", "type=global", "user_agent=Campus-VoIP-Lab", "", "[transport-udp]", "type=transport", "protocol=udp", "bind=0.0.0.0:5060", ""]
    for ext in EXTENSIONS:
        lines += [f"[{ext}]", "type=aor", "max_contacts=1", "remove_existing=yes", "qualify_frequency=30", "", f"[auth{ext}]", "type=auth", "auth_type=userpass", f"username={ext}", f"password={values['SIP_PASSWORD_'+ext]}", "", f"[{ext}]", "type=endpoint", f"aors={ext}", f"auth=auth{ext}", "context=campus-internal", "disallow=all", "allow=ulaw,alaw", "transport=transport-udp", "direct_media=no", "rtp_symmetric=yes", "force_rport=yes", "rewrite_contact=yes", "dtmf_mode=rfc4733", f"callerid={ext} <{ext}>", ""]
    (output / "pjsip.conf").write_text("\n".join(lines))
    template = Path(__file__).parents[1] / "configs/asterisk/voicemail.conf"
    text = template.read_text()
    for ext in EXTENSIONS:
        text = text.replace(f"VOICEMAIL_PIN_{ext}", values[f"VOICEMAIL_PIN_{ext}"])
    (output / "voicemail.conf").write_text(text)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--lab-network", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    render(args.output, credentials(Path("local")))

