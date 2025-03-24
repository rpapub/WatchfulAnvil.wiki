# How to Loop Through Workflows in a UiPath Project

## Overview
When developing custom Workflow Analyzer rules for UiPath Studio, you may need to iterate through all workflows in a project to analyze specific activities. This guide explains how to loop through all workflows in a project using UiPath's `IProjectModel` interface.

---

## Steps to Loop Through Workflows

### 1. Implementing the Rule
A rule is registered using `IProjectModel`, which provides access to all workflows within the project. This is done inside the `Get()` method:

```csharp
public Rule<IProjectModel> Get()
{
    return new Rule<IProjectModel>(Strings.CPM_USG_000_Name, RuleId, InspectProjectForShouldStop)
    {
        RecommendationMessage = Strings.CPM_USG_000_Recommendation,
        DefaultErrorLevel = TraceLevel.Error,
        DocumentationLink = "https://github.com/rpapub/WatchfulAnvil"
    };
}
```

### 2. Iterating Through Workflows
Using `projectModel.Workflows`, you can iterate through all workflows in the project. This method ensures that every workflow is inspected.

```csharp
private bool AnyWorkflowContainsShouldStop(IProjectModel projectModel)
{
    foreach (var workflow in projectModel.Workflows)
    {
        if (workflow.Root != null && ContainsShouldStopActivity(workflow.Root))
        {
            return true; // Stop checking if one is found
        }
    }
    return false; // No workflow contains 'ShouldStop'
}
```

### 3. Checking Each Workflow for a Specific Activity
Each workflow has a `Root` activity that serves as the entry point for recursive activity analysis.

```csharp
private bool ContainsShouldStopActivity(IActivityModel activity)
{
    if (activity.Type.Contains("ShouldStop") || activity.ToolboxName.Contains("ShouldStop"))
    {
        return true;
    }

    return activity.Children?.Any(ContainsShouldStopActivity) ?? false;
}
```

### 4. Integrating the Rule into UiPath
The rule is added to the Workflow Analyzer using:

```csharp
public void Initialize(IAnalyzerConfigurationService workflowAnalyzerConfigService)
{
    workflowAnalyzerConfigService.AddRule<IProjectModel>(Get());
}
```

---

## Summary
By following these steps, you can loop through all workflows in a UiPath project and analyze them for specific activity usage. This approach is useful for enforcing best practices, identifying inefficiencies, and ensuring compliance with automation standards.

