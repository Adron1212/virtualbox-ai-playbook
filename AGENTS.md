# Instructions for AI agents

These are portable project instructions, not a transcript or a copy of any platform's hidden system prompt. Adapt tool names only after reading the tools' current documentation.

## Before interacting

- Identify the exact VM and guest window. Distinguish the host from the guest at every step.
- Discover the available computer-control tools and read their current action, screenshot, keyboard, and interruption rules. Never guess tool signatures.
- Observe the current screen before acting. Re-observe after navigation, dialogs, failed actions, or any interruption.
- Prefer a disposable VM snapshot before installation or configuration changes. Do not alter the host OS for a guest-only exercise.
- Confirm shared-folder name, direction, and write permissions before copying files. Preserve source files; copy rather than move.

## Operating rules

- Use documented GUI controls for guest UI. Do not use shell commands, window-manager tricks, automation scripts, or hidden APIs to manipulate/focus the UI.
- Use shell only for permitted non-UI work, such as reading a file or calculating a hash. Do not execute a guest installer on the host.
- Make one consequential change at a time and verify the resulting screen. Avoid blind batches across dialogs.
- If an action is reported as interrupted, re-observe the same app before any retry. If interruption repeats, pause rather than competing with the user.
- Do not infer success from a click being accepted. Verify the resulting dialog, installed app, file, or setting.

## Security handoff

- Never submit an OS authentication or elevation prompt for the user. Stop and ask the user to review it.
- Do not bypass warnings for unknown publishers, unsigned software, malware, certificates, or untrusted sources. If provenance cannot be established, do not run the file.
- User permission to do a lab does not make an unknown publisher trustworthy and does not authorize bypassing a system warning.
- Do not disable security controls, weaken VM isolation, or grant persistent access as a workaround.

## Evidence and reporting

- Capture screenshots from the actual guest at the moment each required result is visible. Keep them associated with the right test and label.
- Record the guest OS, architecture, filename, exact message, settings changed, and event-log findings.
- Separate observed results from expectations and static analysis. A filename is not proof of the executable payload's architecture.
- If a required screenshot or result cannot be obtained, mark it missing. Never fabricate or reconstruct evidence.
- Restore temporary per-file compatibility settings and document any changes that cannot be reverted.

## Completion

Finish only when requested experiments, evidence, and deliverables are verified. If blocked by a security handoff, missing tool capability, or repeated UI interruption, report the exact blocker and leave the VM in a safe, explainable state.
