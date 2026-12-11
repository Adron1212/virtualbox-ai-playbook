# VirtualBox AI Playbook

A practical, tool-agnostic guide for AI agents that operate a VirtualBox guest through documented computer-control tools. It focuses on reliable observation, safe VM setup, shared-folder transfer, compatibility testing, and evidence-based reporting.

This repository contains instructions and a read-only PE architecture inspection script. It does not contain VirtualBox images, installers, user documents, credentials, or copied course materials. It is not affiliated with Oracle or 7-Zip.

## Start here

1. Read [`AGENTS.md`](AGENTS.md) before interacting with a VM.
2. Read [`docs/WORKFLOW.md`](docs/WORKFLOW.md) for the end-to-end process.
3. Use [`docs/COMPATIBILITY-LAB.md`](docs/COMPATIBILITY-LAB.md) for x86/x64/ARM64 exercises.
4. Use [`docs/REPORT-TEMPLATE.md`](docs/REPORT-TEMPLATE.md) to record results and evidence.
5. Inspect a file without executing it:

   ```powershell
   .\scripts\Get-PeArchitecture.ps1 -Path .\sample.exe
   ```

The script reads PE headers and Authenticode status only. It never launches the file.

## Core rule

Observe the actual guest state before acting, use the tool's documented UI controls, and report only results that were observed. If a security prompt, unknown publisher warning, or user-input interruption blocks progress, stop and hand control to the user rather than bypassing it.

## Repository map

- `AGENTS.md` — portable operating instructions for AI agents.
- `docs/WORKFLOW.md` — VM setup, transfer, execution, evidence, and recovery.
- `docs/COMPATIBILITY-LAB.md` — architecture facts and a sample diagnostic exercise.
- `docs/REPORT-TEMPLATE.md` — a fill-in report outline.
- `scripts/Get-PeArchitecture.ps1` — static PE and signature inspection.

## Language

Russian overview: [`README.ru.md`](README.ru.md).

## License

No license is currently specified. Public visibility does not grant permission to reuse the contents; add a license only if the repository owner chooses one.
