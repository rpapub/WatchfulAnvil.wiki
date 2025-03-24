# Checking Specific Activities Based on Their Toolbox Name in UiPath Workflow Analyzer Rules

## Overview
In UiPath Studio, each activity has a **Toolbox Name**, which is the name under which it appears in the **Activities Panel**. When developing custom **Workflow Analyzer Rules**, checking an activity’s Toolbox Name is useful for identifying specific activities, such as `"ShouldStop"`, `"Assign"`, or `"MessageBox"`.

This guide explains how to loop through workflows and inspect activities based on their **Toolbox Name**.

---

## 1️⃣ Accessing Workflows in a Project
A **project-level rule** analyzes all workflows in a UiPath project. To access workflows, use `IProjectModel.Workflows`:

```csharp
private bool AnyWorkflowContainsTargetActivity(IProjectModel projectModel, string targetToolboxName)
{
    foreach (var workflow in projectModel.Workflows)
    {
        if (workflow.Root != null && ContainsTargetActivity(workflow.Root, targetToolboxName))
        {
            return true; // Target activity found in at least one workflow
        }
    }
    return false; // No workflow contains the target activity
}
```

---

## 2️⃣ Scanning for a Specific Toolbox Name
Each **IActivityModel** contains the `ToolboxName` property, which can be used to identify activities. Use recursion to check an activity and its children:

```csharp
private bool ContainsTargetActivity(IActivityModel activity, string targetToolboxName)
{
    if (activity.ToolboxName.Equals(targetToolboxName, StringComparison.OrdinalIgnoreCase))
    {
        return true; // Found the activity
    }

    return activity.Children?.Any(child => ContainsTargetActivity(child, targetToolboxName)) ?? false;
}
```

---

## 3️⃣ Implementing in a Workflow Analyzer Rule
This example enforces that at least one `"ShouldStop"` activity exists in the project:

```csharp
using System.Linq;
using UiPath.Studio.Activities.Api;
using UiPath.Studio.Activities.Api.Analyzer;
using UiPath.Studio.Activities.Api.Analyzer.Rules;
using UiPath.Studio.Analyzer.Models;
using CPRIMA.WorkflowAnalyzerRules.LocalizationResources;

namespace CPRIMA.WorkflowAnalyzerRules.Rules.Usage
{
    public class ShouldStopActivityRule : IRegisterAnalyzerConfiguration
    {
        private const string RuleId = "CPM-USG-001";

        public Rule<IProjectModel> Get()
        {
            return new Rule<IProjectModel>(Strings.CPM_USG_001_Name, RuleId, InspectProjectForShouldStop)
            {
                RecommendationMessage = Strings.CPM_USG_001_Recommendation,
                DefaultErrorLevel = System.Diagnostics.TraceLevel.Error,
                DocumentationLink = "https://github.com/rpapub/WatchfulAnvil"
            };
        }

        public void Initialize(IAnalyzerConfigurationService workflowAnalyzerConfigService)
        {
            workflowAnalyzerConfigService.AddRule<IProjectModel>(Get());
        }

        private InspectionResult InspectProjectForShouldStop(IProjectModel projectModel, Rule configuredRule)
        {
            bool foundShouldStop = AnyWorkflowContainsTargetActivity(projectModel, "ShouldStop");

            return foundShouldStop
                ? new InspectionResult { HasErrors = false }
                : new InspectionResult
                {
                    HasErrors = true,
                    RecommendationMessage = configuredRule.RecommendationMessage,
                    ErrorLevel = System.Diagnostics.TraceLevel.Error
                };
        }

        private bool AnyWorkflowContainsTargetActivity(IProjectModel projectModel, string targetToolboxName)
        {
            foreach (var workflow in projectModel.Workflows)
            {
                if (workflow.Root != null && ContainsTargetActivity(workflow.Root, targetToolboxName))
                {
                    return true;
                }
            }
            return false;
        }

        private bool ContainsTargetActivity(IActivityModel activity, string targetToolboxName)
        {
            if (activity.ToolboxName.Equals(targetToolboxName, System.StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            return activity.Children?.Any(child => ContainsTargetActivity(child, targetToolboxName)) ?? false;
        }
    }
}
```

---

## ✅ Key Takeaways
1. **Toolbox Name** represents how an activity appears in UiPath Studio.
2. **Use `IProjectModel.Workflows`** to iterate over all workflows in a project.
3. **Check `IActivityModel.ToolboxName`** to identify specific activities.
4. **Use recursion** to scan both parent and child activities.

---

With this implementation, your **custom rule** will ensure that a specific activity (e.g., `"ShouldStop"`) is **present in the project**. 🚀
