
# 🛠️ Installer Logic and UX


The installer deploys Workflow Analyzer rule DLLs to the appropriate UiPath Studio rule folders, based on filesystem probing or user input.

---

## 🎯 Objectives

- Auto-detect target paths based on actual folder presence
- Optionally allow manual override via folder picker
- Support both admin (system) and user installs
- Work offline and without registry dependencies
- Be robust, reversible, and scriptable

---

### 📦 DLL Deployment Mapping


The 📄 **UiPath Version → Target Folder → Workflow Analyzer rule build DLL**

| **UiPath Studio Version** | **Target Folder (Install Mode)**                                   | **Rule Build DLL to Install** |
| ------------------------- | ------------------------------------------------------------------ | ----------------------------- |
| **< 2021.10**             | `%ProgramFiles%\UiPath\Studio\Rules` *(system mode)*               | `net461`                      |
| **< 2021.10**             | `%LocalAppData%\Programs\UiPath\Studio\Rules` *(user mode)*        | `net461`                      |
| **2021.10 – < 2024.10     | `%ProgramFiles%\UiPath\Studio\net461\Rules` *(system mode)*        | `net461`                      |
| **2021.10 – < 2024.10     | `%LocalAppData%\Programs\UiPath\Studio\net461\Rules` *(user mode)* | `net461`                      |
| **2021.10 – < 2024.10     | `%ProgramFiles%\UiPath\Studio\Rules\net6.0` *(system mode)*        | `net6.0`                      |
| **2021.10 – < 2024.10     | `%LocalAppData%\Programs\UiPath\Studio\Rules\net6.0` *(user mode)* | `net6.0`                      |
| **2024.10+**              | `%ProgramFiles%\UiPath\Studio\Rules\net8.0` *(system mode)*        | `net8.0`                      |
| **2024.10+**              | `%LocalAppData%\Programs\UiPath\Studio\Rules\net8.0` *(user mode)* | `net8.0`                      |
| **2024.10+**              | `%ProgramFiles%\UiPath\Studio\net472\Rules` *(system mode)*        | `net461`                      |
| **2024.10+**              | `%LocalAppData%\Programs\UiPath\Studio\net472\Rules` *(user mode)* | `net461`                      |
| User-selected (override)  | *user-defined* folder (any location)                               | `net6.0`                      |
| Fallback / Unknown        | `%Public%\Documents\UiPath\Rules` *(fallback)*                     | `net6.0`                      |


---

### 🔁 Target Folder Selection Logic

```pseudocode
function DetermineInstallTargets():
    if USER_SELECTED_FOLDER is not empty:
        return [
            { source: "net6.0",  target: USER_SELECTED_FOLDER }
        ]

    results = []

    // net8.0 → UiPath 2024.10+ (Windows & cross-platform)
    if dir_exists("%LOCALAPPDATA%\\Programs\\UiPath\\Studio\\Rules\\net8.0") OR
       dir_exists("%ProgramFiles%\\UiPath\\Studio\\Rules\\net8.0"):
        results.append({ source: "net8.0", target: existing_path })

    // net6.0 → UiPath 2021.10+ (Windows & cross-platform)
    if dir_exists("%LOCALAPPDATA%\\Programs\\UiPath\\Studio\\Rules\\net6.0") OR
       dir_exists("%ProgramFiles%\\UiPath\\Studio\\Rules\\net6.0"):
        results.append({ source: "net6.0", target: existing_path })

    // net472 → UiPath 2025+ (Windows-Legacy)
    if dir_exists("%LOCALAPPDATA%\\Programs\\UiPath\\Studio\\net472\\Rules") OR
       dir_exists("%ProgramFiles%\\UiPath\\Studio\\net472\\Rules"):
        results.append({ source: "net461", target: existing_path })

    // net461 → UiPath 2021.10–2023.x (Windows-Legacy)
    if dir_exists("%LOCALAPPDATA%\\Programs\\UiPath\\Studio\\net461\\Rules") OR
       dir_exists("%ProgramFiles%\\UiPath\\Studio\\net461\\Rules"):
        results.append({ source: "net461", target: existing_path })

    if results is not empty:
        return results

    // Fallback
    return [
        { source: "net6.0", target: "%PUBLIC%\\Documents\\UiPath\\Rules" }
    ]

```

---

### 🔄 Flow Diagram


```
                ┌──────────────────────────────────────────────┐
                │ 1. Is the installer running in silent mode?  │
                └──────────────────────────────────────────────┘
                                │
                  ┌────────────┴────────────┐
                  │                         │
                Yes                       No
                  │                         │
  ┌───────────────────────────────┐     ┌─────────────────────────────────────────────┐
  │ Proceed with autodetection    │     │ 2. User selects detection mode via UI       │
  └───────────────────────────────┘     └─────────────────────────────────────────────┘
                                                │
                                   ┌────────────┴────────────┐
                                   │                         │
                          Auto-detect selected     Custom folder selected
                                   │                         │
                  ┌─────────────────────────────────┐     ┌────────────────────────────────────────────┐
                  │ Probe known UiPath rule paths   │     │ Install net6.0 DLL to selected folder      │
                  └─────────────────────────────────┘     └────────────────────────────────────────────┘
                                   │
                      ┌────────────┴───────────────────┐
                      │ Any matching folders found?    │
                      └────────────┬───────────────────┘
                                   │
                            Yes   ▼
                          ┌─────────────────────────────────────────────┐
                          │ For each known folder:                      │
                          │ - Determine matching source (e.g. net6.0)   │
                          │ - Copy rule DLL to that folder              │
                          └─────────────────────────────────────────────┘
                            No ▼
                          ┌────────────────────────────────────────────────────┐
                          │ Fallback: use %Public%\Documents\UiPath\Rules      │
                          │ - Copy net6.0 DLL to that folder                   │
                          └────────────────────────────────────────────────────┘
```


---

### 🧪 Silent Mode Support

- The installer supports `/SILENT` and `/VERYSILENT`
- In silent mode, auto-detection is always used
- The same detection logic applies without user interaction

---

### 🧹 Uninstallation

- Future distribution installers will clean only known files
- Strategy: track files via log or deterministic pattern matching








