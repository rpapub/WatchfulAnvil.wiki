# **Installing Inno Setup for Developers**

Inno Setup is a scriptable, lightweight Windows installer builder that produces `.exe` installers. It supports advanced install logic, conditional file deployment, elevation, and uninstall — making it a strong fit for developer tools or custom UiPath Workflow Analyzer rules.

---

## 🔧 **System Requirements**
- **Windows 10 or later**
- Optional: [PowerShell 5+](https://learn.microsoft.com/en-us/powershell/)
- Optional: [Inno Setup Preprocessor (ISPP)](https://jrsoftware.org/isinfo.php#ispp)
- **Note:** Inno Setup runs only on Windows; not available for Linux or macOS

---

## ✅ **Installation Methods**

### ✅ Option 1: Install via Chocolatey (Recommended for CI)

Inno Setup can be installed non-interactively via [Chocolatey](https://chocolatey.org/), which is preinstalled on GitHub Actions `windows-latest` runners.

```yaml
- name: Install Inno Setup via Chocolatey
  run: choco install innosetup --no-progress --yes
```

This installs `ISCC.exe` to:
```
C:\Program Files (x86)\Inno Setup 6\
```

You can verify the CLI is available:

```yaml
- name: Verify Inno Setup CLI
  run: iscc /?
```

---

### ⚙️ Option 2: Manual Installation from Official Source

If the latest version is required (beyond Chocolatey’s version), download and install silently using PowerShell:

```yaml
- name: Download & Install Latest Inno Setup
  run: |
    Invoke-WebRequest -Uri "https://jrsoftware.org/download.php/is.exe" -OutFile is.exe
    Start-Process .\is.exe -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -Wait
```

This installs Inno Setup silently using default paths.

---

## 📎 **Authoring Inno Setup Scripts**

Scripts use `.iss` files. Example:

```ini
[Setup]
AppName=CPRIMA Workflow Analyzer Rules
AppVersion=0.1.0
DefaultDirName={pf}\CPRIMA.WorkflowAnalyzerRules
OutputBaseFilename=CPRIMA.WorkflowAnalyzerRules-Installer

[Files]
Source: "net8.0\CPRIMA.WorkflowAnalyzerRules.dll"; DestDir: "{app}\net8.0"

[Run]
Filename: "powershell.exe"; \
  Parameters: "-ExecutionPolicy Bypass -File ""{tmp}\install.ps1"""; \
  Flags: runhidden
```

---

## 🛠️ **Build the Installer**

```bash
ISCC.exe CPRIMA.WorkflowAnalyzerRules.iss
```

In GitHub Actions:

```yaml
- name: Build Inno Installer
  run: iscc installer/CPRIMA.WorkflowAnalyzerRules.iss
```

---

## 📜 **Licensing & Legal Terms**

- Freeware for commercial and non-commercial use
- Redistribution allowed
- [License](https://jrsoftware.org/files/is/license.txt)

---

## 📞 **Support Model**

| Channel                                                                 | Description           |
| ----------------------------------------------------------------------- | --------------------- |
| [Official Site](https://jrsoftware.org/)                                | Downloads, changelogs |
| [Documentation](https://jrsoftware.org/isinfo.php)                      | Scripting reference   |
| [Community Forum](https://news.jrsoftware.org/news/innosetup/)          | Peer discussion       |
| [Stack Overflow](https://stackoverflow.com/questions/tagged/inno-setup) | Technical Q&A         |

---

## 🚫 **Limitations**

| Area                         | Limitation            |
| ---------------------------- | --------------------- |
| Cross-platform builds        | ❌ Windows-only        |
| `.msi` generation            | ❌ EXE installers only |
| Enterprise policy deployment | ⚠️ Requires scripting  |

---

## ✅ Summary

Inno Setup is ideal for **file-aware, flexible Windows installers** where `.msi` and declarative tools like WiX fall short. Use Chocolatey for CI installation, and author `.iss` scripts for repeatable builds. Pair with PowerShell to add dynamic runtime behavior (e.g., folder detection).
