# VirtualBox workflow

## 1. Prepare the guest

1. Confirm the VM name, running state, guest OS, and architecture in the guest UI.
2. Take or verify a disposable snapshot before installing software or changing guest settings.
3. Keep the host and guest roles explicit. Perform lab installations only inside the guest.
4. If shared folders are required, configure a specifically named host folder with only the required access. Install Guest Additions from the VirtualBox-provided image when needed, then reboot the guest if requested.
5. Verify the share from inside the guest. Common Windows locations include a mapped drive or `\\VBOXSVR\<share-name>`; availability depends on Guest Additions and the VM configuration.

Do not assume that a configured share is mounted. A path error such as `0x80070035` is a failed transfer, not proof the files are absent.

## 2. Transfer inputs

- Copy only the named input files into a dedicated guest working folder.
- Confirm filenames, sizes, and—when useful—hashes after copying.
- Keep original inputs unchanged. Avoid copying unrelated host files into the guest.
- Do not transfer or publish personal documents, tokens, credentials, VM disks, or screenshots containing private information.

## 3. Run a lab test

1. Read the exercise instructions and identify each required observation before acting.
2. Inspect the file name, properties, signature status, and architecture where relevant.
3. Run only the user-designated input in the guest. Never install it on the host.
4. Handle UAC, authentication, and security warnings as user handoffs. Do not click either choice on an OS authentication prompt. Do not bypass an unknown-publisher or unsigned-software warning.
5. Change only the specific per-file or guest setting required by the exercise. Record the original value and restore temporary settings afterward.
6. Observe the result directly. If a compatibility troubleshooter proposes an unrelated setting, do not apply it blindly.

## 4. Collect evidence

Capture a screenshot while each required state is visible. Typical evidence includes:

- guest desktop and system architecture;
- test files in the guest working folder;
- file properties and signature details;
- the exact incompatibility message;
- troubleshooter recommendation and outcome;
- temporary compatibility setting and retest result;
- relevant Application event-log entries or a documented absence of related entries;
- successful launch of a compatible build.

Use the exercise's required filenames and numbering. Keep screenshots readable and avoid cropping out the OS, dialog title, or relevant message. A tool call returning “done” is not evidence that the desired screen appeared.

## 5. Report and recover

- Fill reports only with observed facts. Clearly label expectations, static inspection, and unverified steps.
- Include the exact error text and explain what evidence supports the diagnosis.
- If the task is incomplete, state the blocker and do not call the report finished.
- After testing, restore the VM snapshot when appropriate. Do not delete user data or snapshots without authorization.
