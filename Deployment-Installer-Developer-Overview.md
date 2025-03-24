# 🛠️ Watchful Anvil Installer – Developer Overview

The **Watchful Anvil Installer** is designed to:

1. **Support both admin and user installations** (with or without UAC)
2. **Automatically detect the correct UiPath Studio rule target folders**
3. **Install all Workflow Analyzer rule projects found in the repo output**
   - e.g. `CPRIMA.WorkflowAnalyzerRules.dll`, `XYZ.WorkflowAnalyzerRules.dll`, etc.

---

## 🗂 Installer Layout

```text
installer/
├── WatchfulAnvil_Installer_Admin.iss      ← Uses UAC, installs to system paths
├── WatchfulAnvil_Installer_User.iss       ← No UAC, installs to user-accessible paths
├── Shared_Defines.iss                     ← App metadata (name, version, output paths)
├── Shared_Code.iss                        ← Shared detection logic, wizard flow
├── Shared_Files_DeployWrite.iss           ← Real file copy logic (enabled by default)
├── Shared_Files_DebugReadonly.iss         ← Optional dry-run config (no writes)
```

---

## ⚙️ Behavior

- The installer **shows a wizard UI** with two options:
  1. **Auto-detect** appropriate rule folder(s) based on installed UiPath Studio versions
  2. **Let user select a folder manually** (via folder picker)

- If the user selects a folder, that folder is used as the only target (receiving a `net6.0` DLL).
- If auto-detect is used, the installer checks for known UiPath versions and installs the appropriate DLL(s) to all matching folders:
  - `%ProgramFiles%\UiPath\Studio\Rules\net8.0`
  - `%ProgramFiles%\UiPath\Studio\Rules\net6.0`
  - `%ProgramFiles%\UiPath\Studio\net461\Rules`
  - etc.
- If no known folders are found, it falls back to:
  **`%Public%\Documents\UiPath\Rules`**
  (suitable for Studio’s “Custom Workflow Analyzer Rules location” setting)

---

## 🧪 Development Mode (Low Priority)

During early development, the installer can be switched to a **debug-only** mode that simulates installation without writing files.

Controlled via:

```pascal
#define MODE_DEBUG
// or
#define MODE_DISTRIBUTION
```

And used to conditionally include either:

- `Shared_Files_DebugReadonly.iss` (simulated)
- `Shared_Files_DeployWrite.iss` (real)

