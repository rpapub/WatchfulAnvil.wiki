# 📘 Watchful-Anvil-Development-Visual-Studio-Solution-Add-Project

Replace all `NAME` placeholders with your actual project name.

## 🧱 Add a New Workflow Analyzer Rules Project

### 1. Create the class library
```powershell
dotnet new classlib -n NAME.WorkflowAnalyzerRules -o ./src/NAME.WorkflowAnalyzerRules
```

### 2. Add it to the solution
```powershell
dotnet sln add ./src/NAME.WorkflowAnalyzerRules/NAME.WorkflowAnalyzerRules.csproj
```

### 3. Remove default class
```powershell
Remove-Item -Force ./src/NAME.WorkflowAnalyzerRules/Class1.cs
```

### 4. Create the rules folder
```powershell
New-Item -ItemType Directory -Force -Path ./src/NAME.WorkflowAnalyzerRules/Rules
```

### 5. Copy template files
```powershell
Copy-Item ./templates/workflow-analyzer-rule/RegisterAnalyzerConfiguration.cs ./src/NAME.WorkflowAnalyzerRules/
New-Item -ItemType Directory -Force -Path ./src/NAME.WorkflowAnalyzerRules/lib-deps
Copy-Item ./templates/workflow-analyzer-rule/lib-deps/* ./src/NAME.WorkflowAnalyzerRules/lib-deps/ -Recurse -Force
Copy-Item ./templates/workflow-analyzer-rule/Project.csproj ./src/NAME.WorkflowAnalyzerRules/NAME.WorkflowAnalyzerRules.csproj -Force
```

## 🌐 Add Localization Support

### 1. Create localization folder and file
```powershell
New-Item -ItemType Directory -Force -Path ./src/NAME.WorkflowAnalyzerRules/LocalizationResources
New-Item -ItemType File -Path ./src/NAME.WorkflowAnalyzerRules/LocalizationResources/Strings.resx
```

### 2. Open `.resx` in Visual Studio

Add key/value entries to auto-generate `Strings.Designer.cs`.


### 3. Add an initial dummy string to `Strings.resx`

Use Visual Studio:

- Open `Strings.resx`
- Add a row like:
  - **Name**: `Dummy`
  - **Value**: `Placeholder`
  - **Comment**: *(optional)*


### 4. Set the ResX custom tool (if not triggered automatically)

For `.resx` files, **Visual Studio relies on a custom tool** to generate `Strings.Designer.cs`.

In Visual Studio:

1. Right-click `Strings.resx` → **Properties**
2. Set **Custom Tool** to:
   ```
   PublicResXFileCodeGenerator
   ```
3. Set **Custom Tool Namespace** to your desired namespace (e.g. `NAME.WorkflowAnalyzerRules.LocalizationResources`)
4. Save the file again

This triggers the creation of `Strings.Designer.cs`. If the file still doesn't appear, rebuild the project.


## 🧪 Add Matching Unit Test Project

### 1. Create the test project
```powershell
dotnet new xunit -n "NAME.WorkflowAnalyzerRules.Tests" -o "tests/NAME.WorkflowAnalyzerRules.Tests" --force
```

### 2. Add test project to solution
```powershell
dotnet sln add "tests/NAME.WorkflowAnalyzerRules.Tests/NAME.WorkflowAnalyzerRules.Tests.csproj"
```

### 3. Reference the main project
```powershell
dotnet add "tests/NAME.WorkflowAnalyzerRules.Tests/NAME.WorkflowAnalyzerRules.Tests.csproj" reference "src/NAME.WorkflowAnalyzerRules/NAME.WorkflowAnalyzerRules.csproj"
```

### 4. change targetFramework to net8.0
```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <TargetFrameworks>net8.0</TargetFrameworks>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
    <IsPackable>false</IsPackable>
  </PropertyGroup>
```

### 5. Adding test dependencies
```powershell
dotnet add tests/NAME.WorkflowAnalyzerRules.Tests package Moq
dotnet add tests/NAME.WorkflowAnalyzerRules.Tests package xunit
dotnet add tests/NAME.WorkflowAnalyzerRules.Tests package Microsoft.NET.Test.Sdk
dotnet add tests/NAME.WorkflowAnalyzerRules.Tests package xunit.runner.visualstudio
````

## ♻️ Revert and Remove the Project

### 1. Remove both projects from the solution
```powershell
dotnet sln remove ./src/NAME.WorkflowAnalyzerRules/NAME.WorkflowAnalyzerRules.csproj
dotnet sln remove ./tests/NAME.WorkflowAnalyzerRules.Tests/NAME.WorkflowAnalyzerRules.Tests.csproj
```

### 2. Delete the directories
```powershell
Remove-Item -Recurse -Force ./src/NAME.WorkflowAnalyzerRules
Remove-Item -Recurse -Force ./tests/NAME.WorkflowAnalyzerRules.Tests
```

### 3. (Optional) Clean up unused references or cache
```powershell
dotnet clean
```
