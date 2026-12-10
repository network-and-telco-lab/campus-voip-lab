# Call scenarios

French: [scénarios d’appel](../fr/call-scenarios.md).

| Number | Function |
|---|---|
| 1001 | Student services |
| 1002 | IT support |
| 1003 | Library |
| 6000 | IVR: 1 French, 2 English; then 1/2/3, 9 repeat, 0 exit |
| 6001 | Parallel group 1001+1002+1003 |
| 7000 | Caller voicemail access |

Validate 1001→1002 and 1002→1001, busy, unavailable and no answer. Leave a message after timeout, retrieve it with the voicemail PIN, and confirm a wrong PIN is rejected. Test both languages, an invalid digit, three invalid attempts and no input. Use the [diagnostic](../en/troubleshooting.md) commands.

