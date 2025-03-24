> [!CAUTION]
> Content needs proof-reading.

# 🛠️ Development Environment Requirements

This page documents all system requirements and installation steps needed to prepare a development environment for building custom **Workflow Analyzer rules** for **UiPath Studio**.

It serves as the foundation for all subsequent learning artifacts in the **HelloWorld Rule Authoring** milestone.

> [!IMPORTANT]
> This Development Environment setup must be completed before attempting to build or pack custom rules in UiPath Studio.
> These Getting Started instructions are tested and verified to work with the versions listed below.

---

## ✅ Supported Platforms and Tooling

| Component            | Supported / Recommended Version                                                                                                                                                                                                                                  |
| -------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Operating System** | Windows 10 or 11 (x64)                                                                                                                                                                                                                                           |
| **UiPath Studio**    | Community or Enterprise, version 2021.10 or later                                                                                                                                                                                                                |
| **.NET SDKs**        | [.NET Framework 4.6.1 Developer Pack](https://dotnet.microsoft.com/en-us/download/dotnet-framework/net461)<br />[.NET 6.0 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/6.0)<br>[.NET 8.0 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/8.0) |
| **Visual Studio**    | [Visual Studio 2022 Community Edition](https://visualstudio.microsoft.com/vs/community/)<br> [Visual Studio 2022 Enterprise Edition](https://visualstudio.microsoft.com/vs/enterprise/)<br>Workloads: `.NET Desktop Development`                                 |

Download the installers from the official sites, as linked above.

<img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__download__008__animation__en__1600x900.gif" alt="This animation guides you through downloading Visual Studio, .NET SDKs, and the .NET Framework development pack." style="width:80%; height:auto;" />

## 🧰 Installing the Development Environment

### Step 1 — Installing Visual Studio 2022+

  - Required workloads:
     - ✅ `.NET Desktop Development`
  - Run the installer with Administrator privileges.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__visualstudio__029__animation__en__1600x900.gif" alt="This animation guides you through installing Visual Studio" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./Plan-System-Requirements-Installation-Visual-Studio-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
    </figure>

> [!CAUTION]
> Community Edition **must not** be used in most enterprise settings.
> A commercial license is likely required — review [license terms](https://visualstudio.microsoft.com/license-terms) carefully.

  - Go to `Tools` → `NuGet Package Manager` → `Package Manager Settings`.
  - Under `Package Sources`, click the **+** button.
  - Enter source details**:
    - **Name:** UiPath-Official
    - **Source:** `https://uipath.pkgs.visualstudio.com/Public.Feeds/_packaging/UiPath-Official/nuget/v3/index.json`
  - Click OK to save and close the dialog.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__customize-nuget-feeds__005__animation__en__1600x900.gif" alt="This animation guides you through an adding the official UiPath NuGet feed in Visual Studio" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./Plan-System-Requirements-Installation-Visual-Studio-NuGet-feed-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
    </figure>


### Step 2 — Installing .NET Framework 4.6.1

  - Needed only for legacy rule targeting scenarios.
     If you are planning to use Workflow Analyzer to analyze even a single "legacy" project, then you need this.
  - Run the installer with Administrator privileges.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__net461__008__animation__en__1600x900.gif" alt="This animation guides you through installing .NET Framework 4.6.1" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./Plan-System-Requirements-Installation-.NET-Framework-4.6.1-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
    </figure>

### Step 3 — Installing .NET SDKs

  - Download from: [https://dotnet.microsoft.com/en-us/download/dotnet](https://dotnet.microsoft.com/en-us/download/dotnet)
  - Run the installer for the .NET 6.0 SDK with Administrator privileges.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__sdk60__013__animation__en__1600x900.gif" alt="This animation guides you through installing .NET 6 SDK" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./Plan-System-Requirements-Installation-.NET-SDK-60-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
    </figure>
  - Run the installer for the .NET 8.0 SDK with Administrator privileges.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__sdk80__013__animation__en__1600x900.gif" alt="This animation guides you through installing .NET 8 SDK" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./Plan-System-Requirements-Installation-.NET-SDK-80-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>

### Step 3 — Installing .NET SDKs

  - It is assumed that you already have UiPath Studio installed.


## 🔍 Verifying the Installation

After installation, confirm your setup with the following steps:

### Verifying .NET CLI Tools

```bash
dotnet --version
```

Expected result:
- The command should print a version number, e.g. `9.0.x`, but more importantly, it should **exit without errors**.
- No need to compare the versions shown in the output; just verify that the command runs successfully.

### Verifying SDK Installations


```bash
dotnet --list-sdks
```

Expected output includes:

```
6.0.x [C:\Program Files\dotnet\sdk]
8.0.x [C:\Program Files\dotnet\sdk]
```

<img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/verify__netsdk__success__011__en__1600x900.png" alt="Verify .NET SDKs" style="width:80%; height:auto;" />


### Verifying .NET Framework 4.6.1 Installation

To confirm .NET Framework 4.6.1 is installed:

1. **Open Settings**
   Press `Windows + I`.

2. **Navigate to Installed Apps**
   - Go to `Apps` → `Installed apps`.

3. **Search for ".NET Framework"**
   - Type `.NET Framework` in the search bar.
   - Look for:
     - **Microsoft .NET Framework 4.6.1 SDK**
     - **Microsoft .NET Framework 4.6.1 Targeting Pack**
     - (Optional) **Targeting Pack (ENU)**

📸 Example:

<img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/verify__net461__success__006__en__1600x900.png" alt="Verify .NET Framework" style="width:80%; height:auto;" />


### Verifying Visual Studio Integration

To confirm Visual Studio is working:

1. **Launch Visual Studio**
   Use the Start Menu or desktop shortcut.

2. **Open a Solution**
   - Go to `File → Open → Project/Solution`.
   - Select any `.sln` file.

3. **Check for Errors**
   - Ensure there are no missing SDK/component warnings.


### Verifying Environment Variables

To confirm required environment variables are available:

1. **Check `DOTNET_ROOT`**
   - This should point to the base directory where .NET SDKs are installed.

2. **Inspect `%ProgramFiles%\dotnet`**
   - This directory should contain one or more installed SDK folders.

3. **Locate the active .NET CLI**
   - Run the following command in your terminal:

     ```bash
     where dotnet
     ```

   - This will show the path your system uses to invoke the `.NET` CLI.

> [!TIP]
> If the command returns no results, check that the .NET SDK is properly installed and your `PATH` variable is configured correctly.


## 🔗 Official Resources

- [Visual Studio Downloads](https://visualstudio.microsoft.com/downloads/)
- [.NET SDK Downloads](https://dotnet.microsoft.com/en-us/download/dotnet)
- [UiPath System Requirements](https://docs.uipath.com/installation-and-upgrade/docs/studio-system-requirements)



## 📌 Next Steps

Once your environment is set up and verified, you can proceed to:

- Fork and open the HelloWorld rule template project
- Learn how to build, pack, and deploy your first rule

➡️ Continue with: [Setup and Verify](./Development-Setup-the-Development-Environment)
