### 📖 Using CPRIMA Workflow Analyzer Rules

These custom rules help enforce best practices in UiPath projects. You can install them **system-wide** (for all projects) or **per-project** using NuGet.

---

## 🔹 **Option 1: System-wide Installation (For All Projects)**

### 📥 **1. Download & Install Rules**

 🚧 **Work-in-progress:** This section is (intentionally) incomplete. Subscribe to [Issue #2](https://github.com/rpapub/WatchfulAnvil/issues/2) for the progress.

<!--
- Obtain the latest **rules installer** from the repository.
- Run the provided **installer script** or manually copy DLLs to the correct `Rules/` folder.
-->

### 📍 **2. Determine Your UiPath Version**
- **UiPath 2024.10.x+** → Copy to `Rules\net8.0`
- **UiPath 2021.10 → 2024.10** → Copy to:
  - `Rules\net6.0` (Windows + Cross-platform)
  - `net461\Rules` (Windows-Legacy)
- **UiPath pre-2021.10** → Copy to `Rules/` (no subfolders)

📌 **Important:** Only install if the folder already exists. Do not manually create it.

### 🚀 **3. Restart UiPath Studio**
Once copied, restart UiPath Studio to apply the new rules.

---

## 🔹 **Option 2: Per-Project Installation via NuGet**

todo

<!--
Use this if you want rules **isolated per project** or if you lack admin access.

### 📥 **1. Install Rules as a NuGet Dependency**
- In UiPath Studio, open the **Manage Packages** window.
- Add the custom feed URL (if required).
- Search for `CPRIMA.WorkflowAnalyzerRules` and install.

### ⚙️ **2. Configure & Use**
- The rules will now be applied only to this project.
- Updates are handled via NuGet.

---

## 🛠 **Troubleshooting**
🔹 **Rules not appearing?**
Ensure the DLLs are in the correct `Rules/` folder and restart UiPath Studio.

🔹 **NuGet package not found?**
Check your feed configuration or manually install via:
```powershell
nuget install CPRIMA.WorkflowAnalyzerRules
```
-->

---

## 📌 **Which Option Should You Choose?**
| Use Case                        | Recommended Installation           |
| ------------------------------- | ---------------------------------- |
| You want rules for all projects | **System-wide (DLLs in `Rules/`)** |
| You lack admin permissions      | **Per-project via NuGet**          |
| Your company uses a shared feed | **Per-project via NuGet**          |

