# FAQ: [todo]

 🚧 **Work-in-progress:** This page is (intentionally) incomplete.

## Q: How to attach to UiPath Studio Workflow Analyzer from Visual Studio for debugging?
**A:** Answer...

## Q: How to detect the first and last activity in a workflow?
**A:** Answer...

## Q: How to analyze the annotations of activities?
**A:** Answer...

## Q: How to get package that an activity belongs to?
**A:** Answer...

## Q: How to analyze the dependencies of a project?
**A:** Answer...

## Q: Which folders to place the dlls for the analyzer to work?
**A:** Answer...

## Q: When to use nuget packages and when to use dlls?
**A:** Answer...

## Q: How to use rules config file?
**A:** Answer...

## Q: how to analyze InvokeCode activity?
**A:** Answer...

## Q: What is the difference between Analyse and Validate?
**A:** Answer...

## Q: How to package the dll as nupkg?
**A:** Answer...

## Q: How to solve the error "Package 'CPRIMA.WorkflowAnalyzerRules' cannot be installed because it depends on package 'UiPath.Activities.Api'."?
```Package 'CPRIMA.WorkflowAnalyzerRules' cannot be installed because it depends on package 'UiPath.Activities.Api'. Studio provides its own version of the package 'UiPath.Activities.Api' and restricts its installation as a dependency.```
**A:** Edit the nuspec file to exclude the dependency on UiPath.Activities.Api. For example, in the nuspec file, change the dependencies section from:

```
    <dependencies>
      <group targetFramework=".NETFramework4.6.1">
        <dependency id="UiPath.Activities.Api" version="23.10.3" exclude="Build,Analyzers" />
      </group>
      <group targetFramework="net6.0">
        <dependency id="UiPath.Activities.Api" version="24.10.1" exclude="Build,Analyzers" />
      </group>
      <group targetFramework="net8.0">
        <dependency id="UiPath.Activities.Api" version="24.10.1" exclude="Build,Analyzers" />
      </group>
    </dependencies>
```
to:
```
<dependencies>
  <group targetFramework=".NETFramework4.6.1" />
  <group targetFramework="net6.0" />
  <group targetFramework="net8.0" />
</dependencies>
```
The software 7zip lets you open the nupkg file and edit the nuspec file.

Then delete the cache for that package in %userprofile%\.nuget\packages\ and install the package in UiPath Studio "Manage Packages" window again.

If the error does not go away, make sure the cache is really deleted.


## See Also
- todo
