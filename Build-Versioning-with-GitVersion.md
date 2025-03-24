# Using GitVersion in this Project

This article shows how to install, configure, and use GitVersion locally and in CI/CD pipelines for .NET classlibraries.

## What is GitVersion?

GitVersion is a tool that automates versioning in .NET projects based on Git commit history and branch names. It follows **Semantic Versioning (SemVer)** principles and integrates seamlessly with CI/CD pipelines, including GitHub Actions.

### Key Features of GitVersion
- Automatically determines the version from Git history
- Supports Git branching models like GitFlow & GitHub Flow
- Updates `.csproj` versions dynamically
- Provides versioning for NuGet packages
- Works with **local builds** and **CI/CD pipelines**

## How GitVersion Works
1. **Analyzes Git history** to determine the latest tagged release.
2. **Checks the current branch** to determine whether it's a feature, fix, release, or mainline branch.
3. **Applies versioning rules** (e.g., increments Major/Minor/Patch based on branch and commit messages).
4. **Outputs the calculated version** for use in build pipelines.

## Versioning Examples

| **Commit/Branch Action**    | **Resulting Version**                  |
| --------------------------- | -------------------------------------- |
| First commit on `main`      | `0.1.0`                                |
| Commit on `develop`         | `0.1.0-alpha.1`                        |
| Another commit on `develop` | `0.1.0-alpha.2`                        |
| Merge `develop → main`      | `0.1.0-5` *(5 commits since last tag)* |
| Tag `v0.1.0` on `main`      | `0.1.0`                                |
| New commit on `main`        | `0.1.1-1` *(1 commit since tag)*       |

## Setting Up GitVersion Locally

To use GitVersion locally, install it as a .NET CLI tool:
```sh
# Install GitVersion globally
 dotnet tool install --global GitVersion.Tool

# Verify installation
 dotnet-gitversion --version
```

### Testing GitVersion Locally
Run the following command inside your project folder to see what version GitVersion would generate:
```sh
dotnet-gitversion
```
If you only need the calculated version:
```sh
dotnet-gitversion /showvariable FullSemVer
```

## How to Configure GitVersion
GitVersion is configured using a `GitVersion.yml` file.
If no file exists, GitVersion uses **default settings** based on **GitFlow**.

GitVersion **does not automatically affect `dotnet build`** unless you explicitly pass the versions.

### Minimal GitVersion.yml Example
```yaml
workflow: GitFlow/v1
```
- Uses **GitFlow defaults**.
- `develop` produces **alpha versions (`X.Y.Z-alpha.N`)**.
- `main` increments **commit count (`X.Y.Z-N`)** until a tag is created.

## Using GitVersion with dotnet build

### Running dotnet build Manually

❌ If you just run:
```powershell
dotnet build
```
🚨 **Problem:**
- It **does not use GitVersion**, and **uses old/stale versions**.


### Running dotnet build with GitVersion

✅ **Solution:** Pass versions explicitly:
```powershell
$version = dotnet-gitversion /output json | ConvertFrom-Json
dotnet build --configuration Release `
    /p:Version=$version.FullSemVer `
    /p:FileVersion=$version.AssemblySemFileVer `
    /p:AssemblyVersion=$version.AssemblySemVer `
    /p:InformationalVersion=$version.InformationalVersion
```
🔹 Ensures **correct versions** in `.dll`.
🔹 Prevents **outdated version numbers**.


### Running dotnet pack with GitVersion

To generate NuGet packages **with correct versions**:
```powershell
dotnet pack --configuration Release --no-build `
    /p:PackageVersion=$version.NuGetVersionV2 `
    /p:Version=$version.FullSemVer `
    /p:FileVersion=$version.AssemblySemFileVer `
    /p:AssemblyVersion=$version.AssemblySemVer `
    /p:InformationalVersion=$version.InformationalVersion
```
✅ **Ensures the correct NuGet package version (`X.Y.Z-alpha.N` on `develop`, `X.Y.Z` on `main`).**
✅ **Prevents NuGet from using old/stale versions.**


## GitHub Actions Integration

Here’s a basic workflow example using GitHub Actions and GitVersion.

To use GitVersion in **GitHub Actions**, we set up an automated workflow to:

1. **Check out the repository**
2. **Run GitVersion to determine the version**
3. **Build the project using the calculated version**
4. **Upload artifacts (DLLs and NuGet packages)**

### **GitHub Actions Workflow with GitVersion**
Create a file at `.github/workflows/build.yml` and add the following:
```yaml
name: Build and Version

on:
  push:
    branches:
      - main
      - develop*
      - feature/*
      - fix/*
      - release/*

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v4
        with:
          fetch-depth: 0  # Ensure full history for GitVersion

      - name: Install .NET SDK
        uses: actions/setup-dotnet@v3
        with:
          dotnet-version: 8.0.x

      - name: Install GitVersion
        run: dotnet tool install --global GitVersion.Tool

      - name: Determine Version
        run: |
          rm -rf .git/gitversion_cache  # Ensure no cached versioning issues
          VERSION=$(dotnet-gitversion /showvariable FullSemVer)
          echo "VERSION=${VERSION}" >> $GITHUB_ENV
          echo "🔹 Version resolved: ${VERSION}"

      - name: Add UiPath NuGet Source
        run: |
          dotnet nuget add source "https://uipath.pkgs.visualstudio.com/Public.Feeds/_packaging/UiPath-Official/nuget/v3/index.json" --name UiPath-Official

      - name: Restore Dependencies
        run: dotnet restore

      - name: Build Solution
        run: dotnet build --configuration Release /p:Version=${{ env.VERSION }}

      - name: Pack NuGet Package (Optional)
        run: dotnet pack --configuration Release --output ./nupkg /p:Version=${{ env.VERSION }}

      - name: Debug Build Output
        run: ls -R src/CPRIMA.WorkflowAnalyzerRules/bin/Release/

      - name: Get Built File Names
        run: |
          # Set default values
          DEFAULT_DLL_NAME="built-dll"
          DEFAULT_NUPKG_NAME="nuget-package"

          # Try to find the actual file names
          DLL_NAME=$(ls src/**/bin/Release/net6.0/*.dll 2>/dev/null | head -n 1 | xargs -n 1 basename || echo "${DEFAULT_DLL_NAME}.dll")
          NUPKG_NAME=$(ls nupkg/*.nupkg 2>/dev/null | head -n 1 | xargs -n 1 basename || echo "${DEFAULT_NUPKG_NAME}.nupkg")

          # Export values to GitHub environment variables
          echo "DLL_NAME=${DLL_NAME}" >> $GITHUB_ENV
          echo "NUPKG_NAME=${NUPKG_NAME}" >> $GITHUB_ENV
          echo "🔹 DLL Name: ${DLL_NAME}"
          echo "🔹 NuGet Package Name: ${NUPKG_NAME}"

      - name: Upload DLL Artifact
        uses: actions/upload-artifact@v4
        with:
          name: ${{ env.DLL_NAME }}-${{ env.VERSION }}
          path: |
            src/**/bin/Release/net6.0/*.dll
            src/**/bin/Release/net8.0/*.dll
            src/**/bin/Release/**/*.dll

      - name: Upload NuGet Package
        uses: actions/upload-artifact@v4
        with:
          name: ${{ env.NUPKG_NAME }}-${{ env.VERSION }}
          path: nupkg/**/*.nupkg
```

## Benefits of GitVersion in CI/CD

✅ **Eliminates manual versioning** mistakes
✅ **Ensures consistent versioning** across all builds
✅ **Works with GitHub Actions, Azure DevOps, and other CI/CD systems**
✅ **Helps automate NuGet package versioning**


## Conclusion

- Add GitVersion to your **local workflow**
- Configure **GitVersion.yml** if needed for custom versioning
- Push changes and verify **GitHub Actions build output**

By integrating GitVersion, you streamline version management and ensure consistent, automated releases 🚀.
