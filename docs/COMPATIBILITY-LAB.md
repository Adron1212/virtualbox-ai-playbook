# Compatibility lab: x86, x64, and ARM64

This example is for a disposable Windows 10 x64 guest. Use only files supplied for the exercise and run them only in the guest.

## Expected architecture behavior

| PE machine | Architecture | Typical Windows 10 x64 behavior |
|---|---|---|
| `0x014C` | x86 / I386 | Usually runs through WoW64 |
| `0x8664` | x64 / AMD64 | Native |
| `0xAA64` | ARM64 | Not executable as native ARM64 code on ordinary x64 Windows |

Compatibility mode can adjust legacy Windows behavior; it does not translate ARM64 machine code into x64. A Windows message such as “This app can't run on your PC” is a symptom to record, not by itself a complete diagnosis.

## Suggested procedure

1. Record the guest OS and system type.
2. Copy the designated x86, x64, and ARM64 test files into a dedicated guest folder.
3. Record filename, size, file properties, Authenticode status, and PE machine type.
4. Attempt only the exercise-designated run. Record the exact result; stop at any OS authentication prompt or untrusted-software warning.
5. Use the Compatibility Troubleshooter only when the exercise requires it. Record its recommendation and whether the program actually starts.
6. If Windows 7 compatibility mode is available, set it only for the test file, retest, and restore the original setting. If the control is unavailable, record that rather than forcing a change.
7. Inspect Windows Logs → Application around the test time. Report relevant entries only; do not attribute unrelated events to the test.
8. Compare actual outcomes and state the supported conclusion.

## Important installer caveat

An installer filename is not proof of its PE machine type or the architecture of the application it installs. Some installers use a 32-bit bootstrapper to deploy a 64-bit payload. Record both the filename and the inspected machine type, and treat them as separate facts.

## Static inspection

Run the included script from PowerShell:

```powershell
.\scripts\Get-PeArchitecture.ps1 -Path .\7z-arm64.exe, .\7z-x64.exe
```

The script reads bytes only. It checks the DOS/PE signatures, reads the COFF `Machine` field, and reports the Authenticode status. It does not extract, install, or execute the file.

The script must be run only where local policy permits. Do not weaken a machine-wide PowerShell execution policy to run it; if execution is blocked, use an organization-approved inspection method.

Expected machine constants:

- `0x014C` — x86 / I386
- `0x8664` — x64 / AMD64
- `0xAA64` — ARM64

If the PE header is malformed or truncated, treat the result as an inspection error. Do not infer an architecture from a partial read.
