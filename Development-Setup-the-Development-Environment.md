> [!CAUTION]
> Content needs proof-reading.

# How to setup the Development Environment

This page describes step-by-step how to arrive at additional custom rules showing up in **UiPath Studio**'s **Workflow Analyzer**.
It is assumed that you have **UiPath Studio** installed and are familiar with the basic concepts of **UiPath Studio** and **Workflow Analyzer**.

No changes to the code are performed in this step. With many user struggling to get the development environment up and running, this page focuses on the verification of the setup of the development environment. These steps are known to work, and in case of failure will serve as a baseline to troubleshoot the setup.

## Step 1 — Obtaining the Repository with Sample Code

The following instructions outline the process of obtaining the repository with the sample code. Depending on the available tools and preferences, two methods are provided: forking and cloning the repository. The process of setting up the development environment remains the same after obtaining the code in the repository.

Please note that this documentation is written with terminal Git commands in mind. If using a Git GUI, the options and commands may differ slightly, but all the functionality should still be available.

Choose a directory, e.g., `C:\Users\<username>\Source\Repos\github.com\rpapub`, to fetch the code into. To create the directory and navigate to it, use the following PowerShell commands:

```powershell
New-Item -Path "C:\Users\$env:USERNAME\Source\Repos\github.com\rpapub" -ItemType Directory -Force
Set-Location -Path "C:\Users\$env:USERNAME\Source\Repos\github.com\rpapub"
```

The first command creates the appropriate folder structure, while the second command changes the working directory to the newly created folder for the next steps.

### Option 1: Forking the Repository

1. Navigate to the [WatchfulAnvil repository](https://github.com/rpapub/WatchfulAnvil), located at https://github.com/rpapub/WatchfulAnvil

2. On the GitHub page, click the **Fork** button at the top-right of the page to create a personal copy of the repository in your GitHub account.

    In the provided GitHub interface, when forking a repository, the option **"Copy the main branch only"** is selected. This ensures that only the **main branch** is copied from the original repository to the fork, rather than all branches.

    #### Explanation for the Forking Process:
    - When **creating the fork**, ensure that the option **"Copy the main branch only"** is selected to copy only the **main branch** from the original repository.
    - This ensures that the forked repository will have the **main branch** and it will be ready for you to work on.

    This option helps to avoid copying unnecessary branches that are not needed in the forked repository.


3. After the fork is created, clone the repository to the local machine:

   ```bash
   git clone https://github.com/your-username/WatchfulAnvil.git
   ```

4. Navigate into the cloned directory:

   ```bash
   cd WatchfulAnvil
   ```
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__repo-clone__003__animation__en__1600x900.gif" alt="This animation guides you through cloning the repo" style="width:80%; height:auto;" />
  <figcaption>The individual images of this sequence can be found <a href="./WatchfulAnvil.wiki/WatchfulAnvil.wiki/Development-Build-Repo-Clone-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
  </figure>

A fork allows users to create a personal copy of a repository, enabling independent development without affecting the original project. The advantage of forking is that it facilitates experimentation and feature development while maintaining a clear path for contributing changes back to the original repository through pull requests.

### Option 2: Cloning the Repository

1. Clone the repository directly to the local machine without forking:

   ```bash
   git clone https://github.com/rpapub/WatchfulAnvil.git
   ```

2. Navigate into the cloned directory:

   ```bash
   cd WatchfulAnvil
   ```

### Common Steps After Cloning or Forking

Regardless of the method used to obtain the repository, the following steps are common:

1. Add the original repository as an upstream remote to keep the fork or clone up to date:

   ```bash
   git remote add upstream https://github.com/rpapub/WatchfulAnvil.git
   ```

2. To sync changes from the original repository when appropriate, fetch the latest updates:

   ```bash
   git fetch upstream
   ```

3. Merge the changes from the upstream into the local repository:

   ```bash
   git merge upstream/main
   ```

This ensures that the local repository is kept in sync with the original project.

## Step 2 — Opening the Code in Visual Studio and Performing an Initial Build

After obtaining the repository, the next step is to open the code in **Visual Studio** and perform an initial build. This process ensures that the development environment is correctly set up and ready for further development. Building a solution that is known to work verifies that all dependencies are correctly configured and that the code compiles without errors. This will then serve as a baseline for future adaptations.

### Opening the Solution in Visual Studio
   After cloning the repository locally, navigate to the folder where it was cloned. Locate the solution file (`.sln`), typically named `WatchfulAnvil.WorkflowAnalyzerRules.sln`, and double-click to open it in Visual Studio. Alternatively, open Visual Studio and use **File > Open > Project/Solution** to locate and open the solution file.

### Performing an Initial Build
   To verify that Visual Studio is correctly configured and the environment is ready for development, trigger an initial build:

   1. In **Visual Studio**, select **Build > Build Solution** (or press `Ctrl+Shift+B`).
   2. Visual Studio will start building the solution and display progress in the **Output** pane.

### Inspecting the Output Pane
   During the build process, the **Output** pane will provide information about the status of the build. The purpose of this step is to ensure that all required components are correctly configured. Here's what to look for:

   - **Successful Build**: If everything is correctly set up, the build will complete successfully, and you should see a message like:
     ```
     ========== Build: 4 succeeded, 0 failed, 0 up-to-date, 0 skipped ==========
     ```
   - **Failed Build**: If the build fails, errors will be listed in the Output pane. These errors may indicate issues with dependencies, project configuration, or other setup-related problems.

### Result of Initial Build

  - **If the Build Succeeds**: This confirms that the IDE and environment are properly configured, and you can proceed with development (e.g., making code changes, running tests).
  - **If the Build Fails**: Review the error messages in the Output pane. These errors may require resolving missing dependencies or adjusting project settings. Refer to troubleshooting sections in the documentation for guidance.
    <figure>
    <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/getting_started__build-hello-world-rule__007__animation__en__1600x900.gif" alt="This animation guides you through an initial build of the Hello World Rule in Visual Studio" style="width:80%; height:auto;" />
    <figcaption>The individual images of this sequence can be found <a href="./WatchfulAnvil.wiki/Development-Build-Hello-World-Rule-Screenshots" >here</a>. Use the browser's back button to return to this page.</figcaption>
    </figure>

## Step 3 — Verifying the Development Setup

Verfication is done by checking the just built output files. The expected output files are `.dll` files for each target framework. The build process should generate these files in the appropriate directories based on the target frameworks specified in the project.

### Verifying the Build Output Files

After successfully building the solution in Visual Studio, verify that the output `.dll` files are generated for each target framework. The expected output should be located in the following paths:

1. For .NET Framework 4.6.1 (`net461`):
   ```
   C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll
   ```

2. For .NET 6.0 (`net6.0`):
   ```
   C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net6.0\HelloWorld.WorkflowAnalyzerRules.dll
   ```

3. For .NET 8.0 (`net8.0`):
   ```
   C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net8.0\HelloWorld.WorkflowAnalyzerRules.dll
   ```

    #### What to Look For
    Ensure that the `.dll` files for each target framework are present in the respective directories. If all files are correctly generated, this confirms that the IDE and build process are properly set up.

4. Result
   - The `.dll` files are known to be generated.

### Step 4 — Creating a NuGet Package Using Solution Explorer in Visual Studio

With the build output in form of dll files verified, the next step is to create a NuGet package from the project. This package can be used for deployment and testing in **UiPath Studio**.

To create a NuGet package from the project, follow these steps in **Visual Studio**. This process will generate a `.nupkg` file that can be used for deployment and testing.

1. Open Solution Explorer
   If the **Solution Explorer** is not open, press `Ctrl+Alt+L` to open it. This panel shows the structure of your solution and its projects.

2. Navigate to the Project Directory
   In **Solution Explorer**, expand the `src` folder, then locate the `HelloWorld.WorkflowAnalyzerRules` project.

3. Right-click the Project
   Right-click on the `HelloWorld.WorkflowAnalyzerRules` project.

4. Select Pack
   From the context menu, select **Pack**. This will trigger Visual Studio to start the process of building and packaging the project into a `.nupkg` file.

5. Monitor the Output Pane
   During the packaging process, the **Output Pane** will display detailed logs of the build and packaging. This provides useful information for verifying that the process is running correctly.

   Here's an example of what to look for in the **Output Pane**:
   ```
   Build started at 20:39...
   1>------ Build started: Project: HelloWorld.WorkflowAnalyzerRules, Configuration: Debug Any CPU ------
   1>HelloWorld.WorkflowAnalyzerRules -> C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net6.0\HelloWorld.WorkflowAnalyzerRules.dll
   1>HelloWorld.WorkflowAnalyzerRules -> C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll
   1>HelloWorld.WorkflowAnalyzerRules -> C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net8.0\HelloWorld.WorkflowAnalyzerRules.dll
   1>The package HelloWorld.WorkflowAnalyzerRules.0.1.0-alpha is missing a readme. Go to https://aka.ms/nuget/authoring-best-practices/readme to learn why package readmes are important.
   1>Successfully created package 'C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\HelloWorld.WorkflowAnalyzerRules.0.1.0-alpha.nupkg'.
   ========== Build: 1 succeeded, 0 failed, 0 up-to-date, 0 skipped ==========
   ========== Build completed at 20:39 and took 04,964 seconds ==========
   ```

6. Locate the Output Package
   Once the process completes successfully, the `.nupkg` file will be located in the `bin\Debug` directory, typically:
   ```
   D:\github.com\cprima\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\HelloWorld.WorkflowAnalyzerRules.0.1.0-alpha.nupkg
   ```

   If the build is successful, the Output Pane will indicate that the package was created:
   ```
   Successfully created package 'D:\github.com\cprima\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\HelloWorld.WorkflowAnalyzerRules.0.1.0-alpha.nupkg'.
   ```

7. Result
   - The `.nupkg` file is known to be generated.

## Step 5 — Deploying and Testing Custom UiPath Studio Workflow Analyzer Rules

There are two ways to deploy custom rules to **UiPath Studio**. The first method is to copy the `.dll` files to the appropriate folders in the **UiPath Studio** installation directory. The second method is to create a NuGet package and publish it to a local or networked NuGet feed. Both have advantages and disadvantages.

The first method is the most straightforward and is suitable for quick testing and development, but requires Windows Explorer access to the installation directory. It is also less robust, as it does not allow for easy versioning or distribution of the custom rules. It is however the installation-wide solution, meaning that all users and all projects of the UiPath Studio installation will have access to the custom rules.

The second method, creating a NuGet package, is more complex but allows for easier distribution and versioning of the custom rules. It also allows for easier testing and deployment in different environments. But with nupkg files being a dependency on a per-project basis, it means that only one project has access to these custom rules. This method is not recommended for production deployment because dependencies for the static code analysis have no justification to be present in a production package.


### Deploying Custom Rules as DLL Files in UiPath Studio

To ensure your custom **UiPath Studio Workflow Analyzer** rules dll files are correctly deployed and detected, follow these steps. The deployment process depends on your **UiPath Studio version**, the **installation mode**, and the **project type** you are working with (i.e., **legacy** or **Windows** projects).

These instructions document the deployment of both **legacy** and **Windows** projects, as the maintenance of "legacy" projects is still a requirement for many organizations.


#### Identifying Your UiPath Studio Version and Installation Mode

> [!IMPORTANT]
> Placing the dll files in the correct folder is essential for the rule to show up in the Workflow Analyzer settings.

##### Identifying UiPath Studio Version

To identify the **UiPath Studio version**:

1. Open **UiPath Studio**.
2. Go to **Help** under the **Settings** menu.
3. The **Studio Version** will be displayed there. Note the version for reference.

##### Identifying Installation Mode (User or System)

You need to know whether **UiPath Studio** is installed in **user mode** or **system mode**. Here’s how to identify the installation mode:

1. **For System Mode**:
   The installation is done for all users on the machine and typically resides in `C:\Program Files\UiPath\Studio\`.

2. **For User Mode**:
   The installation is for the current user only and typically resides in `C:\Users\<YourUsername>\AppData\Local\Programs\UiPath\Studio\`.

You can verify the installation mode by checking where **UiPath Studio** is installed:
- **System Mode**: Installed in `C:\Program Files\UiPath\Studio\`
- **User Mode**: Installed in `C:\Users\<YourUsername>\AppData\Local\Programs\UiPath\Studio\`

#### Understanding DLL Differences by Project Type

UiPath Studio supports **two types of projects**:

- **Legacy Projects**: These projects target **.NET Framework 4.6.1** (`net461`).
- **Windows Projects**: These projects target **.NET 6.0** (`net6.0`).

The **Workflow Analyzer** will use different sets of rules based on the project type:

- **For Legacy Projects (`net461`)**:
  The analyzer will use the `.dll` compiled for **.NET Framework 4.6.1** (`net461`).

- **For Windows Projects (`net6.0`)**:
  The analyzer will use the `.dll` compiled for **.NET 6.0** (`net6.0`).

This distinction is important because depending on the project type, **UiPath Studio** will invoke different custom rules for analysis.

#### Deploying Custom Rules by Studio Version and Project Type

Once you've identified your **UiPath Studio version**, **installation mode**, and **project type**, you can deploy your custom rules `.dll` file to the appropriate folder.

Here are the instructions for

- UiPath Studio Version ≥ 2024.10
- UiPath Studio Version between 2021.10 and <2024.10
- UiPath Studio Version < 2021.10

##### Deployment for UiPath Studio ≥ 2024.10

For **UiPath Studio version 2024.10 and newer**:

- **Target Folders**:
  - **System Mode**:
    ```
    %ProgramFiles%\UiPath\Studio\Rules\net8.0
    ```
  - **User Mode**:
    ```
    %LocalAppData%\Programs\UiPath\Studio\Rules\net8.0
    ```

- **DLL to Install**:
  - Prepare to install the `.dll` file for `net8.0`:
    `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net8.0\HelloWorld.WorkflowAnalyzerRules.dll`


##### Deployment for UiPath Studio 2021.10 to <2024.10

For **UiPath Studio versions between 2021.10 and before 2024.10**:

- **For Legacy Projects (`net461`)**:
  - **Target Folders**:
    - **System Mode**:
      ```
      %ProgramFiles%\UiPath\Studio\net461\Rules
      ```
    - **User Mode**:
      ```
      %LocalAppData%\Programs\UiPath\Studio\net461\Rules
      ```

  - **DLL to Install**:
    - Prepare to install the `.dll` file for `net461`:
    `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll`

- **For Windows Projects (`net6.0`)**:
  - **Target Folders**:
    - **System Mode**:
      ```
      %ProgramFiles%\UiPath\Studio\Rules\net6.0
      ```
    - **User Mode**:
      ```
      %LocalAppData%\Programs\UiPath\Studio\Rules\net6.0
      ```

  - **DLL to Install**:
    - Prepare to install the `.dll` file for `net6.0`:
    `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net6.0\HelloWorld.WorkflowAnalyzerRules.dll`

##### Deployment for UiPath Studio < 2021.10

For **UiPath Studio versions before 2021.10**:

- **For Legacy Projects (`net461`)**:
  - **Target Folders**:
    - **System Mode**:
      ```
      %ProgramFiles%\UiPath\Studio\Rules
      ```
    - **User Mode**:
      ```
      %LocalAppData%\Programs\UiPath\Studio\Rules
      ```

  - **DLL to Install**:
    - Prepare to install the `.dll` file for `net461`:
    `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll`



#### Copying the .DLL File to the Correct Folder

After identifying your version, mode, and project type, copy the correct `.dll` file to the appropriate folder:

1. **For UiPath Studio Version ≥ 2024.10**:
  - **System Mode**:
    Copy the `.dll` file
      - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net8.0\HelloWorld.WorkflowAnalyzerRules.dll`
      - to `%ProgramFiles%\UiPath\Studio\Rules\net8.0`.
  - **User Mode**:
    Copy the `.dll` file
      - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net8.0\HelloWorld.WorkflowAnalyzerRules.dll`
      - to `%LocalAppData%\Programs\UiPath\Studio\Rules\net8.0`.

2. **For UiPath Studio Version 2021.10 - 2024.9**:
  - **For `net461` (Legacy Project)**:
    - **System Mode**:
      Copy the `.dll`
        - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll`
        - to `%ProgramFiles%\UiPath\Studio\net461\Rules`.
    - **User Mode**:
      Copy the `.dll`
        - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net461\HelloWorld.WorkflowAnalyzerRules.dll`
        - to `%LocalAppData%\Programs\UiPath\Studio\net461\Rules`.
  - **For `net6.0` (Windows Project)**:
    - **System Mode**:
      Copy the `.dll`
        - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net6.0\HelloWorld.WorkflowAnalyzerRules.dll`
        - to `%ProgramFiles%\UiPath\Studio\Rules\net6.0`.
    - **User Mode**:
      Copy the `.dll`
        - from `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\net6.0\HelloWorld.WorkflowAnalyzerRules.dll`
        - to `%LocalAppData%\Programs\UiPath\Studio\Rules\net6.0`.



#### Verifying Rule Deployment in UiPath Studio

1. Open UiPath Studio.
2. Open a project for each project type "legacy" and "Windows".
3. Open the **Workflow Analyzer** to verify that the custom rules are visible. Expected behavior is: HWR-SAMPLE-001 is shown in the **Workflow Analyzer**.
      <img src="https://rpapub.github.io/WatchfulAnvil/assets/img/getting-started/verify__UiPathStudio__001__WorkflowAnalyzer__en__1600x900.png" alt="Verify UiPath Studio Workflow Analyzer loading HelloWorldRule" style="width:80%; height:auto;" />

#### Result of Rule Deployment

- If the custom rules are detected in **UiPath Studio**, the development environment is set up for own custom rules development.


### Step 6 — Deploying Custom Rules as a `nupkg` Package in UiPath Studio

To ensure your custom **UiPath Studio Workflow Analyzer** rules `nupkg` package is correctly detected, follow these steps. As the `nupkg` package contains dll files for all targetFrameworks, it is not necessary to deploy the dll files separately. The deployment process only requires one `nupkg` package to be deployed.

#### Publishing the Custom Rules as a NuGet Package
   The custom rules need to be packaged into a NuGet package, which can be consumed by UiPath Studio. To do this:

  - Publish the NuGet Package Locally:
     To make the custom rules available for UiPath Studio, the next step is to publish the `.nupkg` file to a local or networked NuGet feed. You can do this by creating a local NuGet feed and pointing UiPath Studio to it.
  - Use the `nupkg` package:
    `C:\Users\<username>\Source\Repos\github.com\rpapub\WatchfulAnvil\src\HelloWorld.WorkflowAnalyzerRules\bin\Debug\HelloWorld.WorkflowAnalyzerRules.0.1.0-alpha.nupkg`

#### Configuring UiPath Studio to Use the Local Package Feed
   Once the custom rules are packaged into a NuGet file and the feed is created, the next step is to configure **UiPath Studio** to access this local feed.

   - Open **UiPath Studio**.
   - Navigate to **Manage Packages** under the **Home** tab.
   - In the **Package Manager**, go to the **Settings** tab.
   - Click the **+** icon to add a new package source.
   - Set the **Name** to something descriptive (e.g., `Local Custom Rules`) and point the **Source** to the folder where your `.nupkg` file is located (e.g., `C:\LocalNuGetFeed`).

#### Installing the Custom Rules in UiPath Studio
   After setting up the package feed:

   - Open the **Manage Packages** window again in UiPath Studio.
   - Under the **Available Packages** tab, select the **Local Custom Rules** feed.
   - Search for your custom rule package (e.g., `HelloWorld.WorkflowAnalyzerRules`), then click **Install**.
   - The custom rules will now be available for use in UiPath Studio.

#### Testing the Custom Rules in UiPath Studio

To verify that the custom rules are detected and applied correctly in UiPath Studio:

1. Open UiPath Studio.
2. Open a project for each project type "legacy" and "Windows".
3. Open the **Workflow Analyzer** to verify that the custom rules are visible.

#### Result of NuGet Deployment

- If the custom rules are detected in **UiPath Studio**, the development environment is set up for own custom rules development.

➡️ Continue with: [Custom Hello World Rule](./Development-Your-First-Hello-World-Custom-Rule)
