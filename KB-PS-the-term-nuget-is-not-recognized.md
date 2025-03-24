# Problem: `nuget` Command Not Recognized

## Symptoms
- Running `nuget` in PowerShell or Command Prompt shows:
  ```
  nuget : The term 'nuget' is not recognized as the name of a cmdlet, function, script file, or executable program.
  Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
  ```
- NuGet-related automation or manual restores fail.

## Root Cause
The `nuget.exe` CLI tool is either:
- Not installed, or
- Installed but not added to the system `PATH`.

## Solution

### ✅ Recommended Fix

#### Solution 1: Download and Install `nuget.exe`

1. **Download `nuget.exe`**
   From the official NuGet distribution page:
   [https://www.nuget.org/downloads](https://www.nuget.org/downloads)

2. **Place it in a known directory**
   For example:
   `C:\Tools\nuget\nuget.exe`

3. **Add that directory to your `PATH`**:
   - Open **System Properties** → **Environment Variables**
   - Under **System variables**, find and edit `Path`
   - Add: `C:\Tools\nuget`

4. **Restart your terminal**
   Open a new PowerShell or Command Prompt window.

5. **Test**:
   ```bash
   nuget help
   ```

---

### 🔄 Alternative Workarounds

- **Option:** Use the full path directly:
  ```powershell
  & "C:\Tools\nuget\nuget.exe" restore MySolution.sln
  ```

- **Option:** Use `dotnet` CLI if working in SDK-compatible projects:
  ```bash
  dotnet restore
  ```

---

## References
- [[NuGet CLI Official Download Page]](https://www.nuget.org/downloads)
- [[NuGet CLI Documentation]](https://learn.microsoft.com/nuget/reference/nuget-exe-cli)
- [[Configure Environment Variables in Windows]](https://learn.microsoft.com/windows/win32/shell/user-environment-variables)
