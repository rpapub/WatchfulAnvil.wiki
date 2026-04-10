# Vendor API vs WatchfulAnvil SDK

This page contrasts the two ways to write a UiPath Workflow Analyzer rule: directly against the UiPath vendor API, and using the WatchfulAnvil SDK abstraction.

---

## The two approaches

### Vendor API (raw)

Write directly against `UiPath.Studio.Activities.Api`. Each rule is a static class with a `Get()` method and a private static `Inspect` method. The static class wrapper is optional — it just helps organise the code.

```csharp
// This static class is not mandatory. It just helps organising the code.
internal static class LogMessageBookendsRule
{
    // Should be as unique as possible and follow the naming convention.
    private const string RuleId          = "MY-WFL-001";
    private const string StartPrefixKey  = "StartPrefix";
    private const string DefaultPrefix   = "Going to";

    internal static Rule<IWorkflowModel> Get()
    {
        var rule = new Rule<IWorkflowModel>("Log Message Bookends", RuleId, Inspect)
        {
            RecommendationMessage = "Workflows must begin and end with a Log Message.",
            // Off and Verbose are not supported.
            ErrorLevel = System.Diagnostics.TraceLevel.Warning
        };
        rule.Parameters.Add(StartPrefixKey, new Parameter
        {
            Key                  = StartPrefixKey,
            DefaultValue         = DefaultPrefix,
            Value                = DefaultPrefix,
            LocalizedDisplayName = "Start log prefix"
        });
        return rule;
    }

    // Executes for each workflow file. Might impact performance.
    // The rule instance is the rule provided above and also contains the user-configured data.
    private static InspectionResult Inspect(IWorkflowModel workflow, Rule ruleInstance)
    {
        // Retrieve the parameter value as configured by the user; fall back to the default.
        var prefix = ruleInstance.Parameters[StartPrefixKey]?.Value ?? DefaultPrefix;

        var messageList = new List<string>();
        // ... inspection logic ...

        if (messageList.Count > 0)
        {
            return new InspectionResult()
            {
                ErrorLevel            = ruleInstance.ErrorLevel,
                HasErrors             = true,
                RecommendationMessage = ruleInstance.RecommendationMessage,
                // A rule can generate more than one message per inspection.
                Messages              = messageList
            };
        }
        return new InspectionResult() { HasErrors = false };
    }
}
```

Registration wires the rule into Studio via `IRegisterAnalyzerConfiguration`. The `HasFeature` guard ensures the rule is only registered when the required Studio version is present:

```csharp
public class RegisterAnalyzerConfiguration : IRegisterAnalyzerConfiguration
{
    public void Initialize(IAnalyzerConfigurationService workflowAnalyzerConfigService)
    {
        // Call HasFeature to register only for a specific Studio version.
        // Without this guard the rule is registered unconditionally.
        if (workflowAnalyzerConfigService.HasFeature(DesignFeatureKeys.WorkflowAnalyzerV9))
            workflowAnalyzerConfigService.AddRule(LogMessageBookendsRule.Get());
    }
}
```

### WatchfulAnvil SDK

Declare metadata as properties on a typed base class. `Get()` assembles the rule; `Initialize()` handles feature gating and registration.

```csharp
public class LogMessageBookendsRule : WorkflowRule
{
    private const string StartPrefixKey     = "StartPrefix";
    private const string DefaultStartPrefix = "Going to";

    protected override string Id               => "MY-WFL-001";
    protected override string Name             => "Log Message Bookends";
    protected override string Recommendation   => "Workflows must begin and end with a Log Message.";
    // Optional: defaults to TraceLevel.Error if omitted.
    protected override TraceLevel DefaultSeverity => TraceLevel.Warning;
    // Optional: omit to leave the documentation link unset.
    protected override string? DocumentationLink => "https://example.com/MY-WFL-001";

    // Remove or set to null to register unconditionally.
    protected override string? RequiredFeature  => DesignFeatureKeys.WorkflowAnalyzerV9;
    // Omit to run on all workflows regardless of annotation.
    protected override string[] RequiresAnyTag  => new[] { "@unit", "@module" };
    // Opt-in: remove or omit to enable by default.
    protected override bool IsEnabledByDefault  => false;

    // Optional: omit if the rule has no configurable parameters.
    protected override void ConfigureParameters(Rule<IWorkflowModel> rule)
    {
        rule.Parameters.Add(StartPrefixKey, new Parameter
        {
            Key                  = StartPrefixKey,
            DefaultValue         = DefaultStartPrefix,
            Value                = DefaultStartPrefix,
            LocalizedDisplayName = "Start log prefix"
        });
    }

    protected override InspectionResult Inspect(IWorkflowModel workflow, Rule rule)
    {
        // Honour @suppress:MY-WFL-001 or @nocheck on the workflow root annotation.
        // No vendor equivalent — handled entirely by WatchfulAnvil.Sdk.Common.AnnotationReader.
        if (AnnotationReader.IsNoCheck(workflow) || AnnotationReader.IsSuppressed(workflow, Id))
            return Pass();

        // Retrieve the parameter value as configured by the user; fall back to the default.
        var prefix = rule.Parameters[StartPrefixKey]?.Value ?? DefaultStartPrefix;

        var messageList = new List<string>();
        // ... inspection logic ...

        if (messageList.Count > 0)
            return Fail(rule, messageList);

        return Pass();
    }
}

// Registration — feature gate is checked automatically inside Initialize().
new LogMessageBookendsRule().Initialize(workflowAnalyzerConfigService);
```

---

## Comparison

| Concern | Vendor API | WatchfulAnvil SDK |
|---|---|---|
| **Metadata location** | Set imperatively on `rule.*` inside `Get()` after construction | Declared as `protected override` properties — co-located with logic |
| **Inspect delegate** | Private static method on the factory class, passed to `Rule<T>` constructor | Named `Inspect` method on the rule class, strongly typed, overridable |
| **Rule + registration split** | Two separate things: static factory class (`Get()`) + `IRegisterAnalyzerConfiguration` | One class per rule; registration is `new MyRule().Initialize(api)` |
| **Feature gating** | Manual: `if (!api.HasFeature(...)) return;` in `Initialize` | Automatic via `RequiredFeature` property on base class |
| **Parameters** | Added inside `Get()` after rule construction | Added in `ConfigureParameters` — separate, testable |
| **`DefaultIsEnabled`** | Set directly on `rule` in `Get()` | `protected override bool IsEnabledByDefault => false;` — top-level property, co-located with other metadata |
| **Annotation tag filter** | Manual early-exit guard in each `Inspect` | `protected override string[] RequiresAnyTag => new[] { "@unit" };` — base class skips `Inspect` if no tag matches |
| **Registration call** | `workflowAnalyzerConfigService.AddRule(MyRule.Get())` | `new MyRule().Initialize(api)` — one call, feature gate included |
| **net461 stub** | Must write a separate stub implementation | `StubRule.WorkflowRule(id, name, recommendation)` — one-liner |
| **Annotation suppression** | Not built in — must be added manually in each inspect | `AnnotationReader.IsSuppressed(workflow, Id)` available in `Common` |
| **Logging** | Must wire `RuleLogger` manually | `RuleLogger` and `AnnotationReader` accessible from `WatchfulAnvil.Sdk.Common` |
| **Boilerplate per rule** | High — feature gate, rule construction, property assignment, registration | Low — only `Id`, `Name`, `Recommendation`, and `Inspect` are required |

---

## When to use which

| Situation | Use |
|---|---|
| Writing a rule for this repo | WatchfulAnvil SDK |
| Integrating a rule from an external vendor sample | Vendor API (then migrate) |
| net461 stub for a legacy Studio target | `StubRule` factory (part of SDK) |
| Exploring the raw API surface | Vendor API in a spike, then wrap |

---

## Scope aliases

The SDK provides four typed base classes that map directly to the vendor scopes:

| SDK class | Vendor scope type | Inspect model |
|---|---|---|
| `ActivityRule` | `Rule<IActivityModel>` | `IActivityModel` |
| `WorkflowRule` | `Rule<IWorkflowModel>` | `IWorkflowModel` |
| `ProjectRule` | `Rule<IProjectModel>` | `IProjectModel` |
| `SummaryRule` | `Rule<IProjectSummary>` | `IProjectSummary` |

---

## Minimum required overrides

To ship a rule with the WatchfulAnvil SDK, only four members are mandatory:

```csharp
protected override string Id          => "PACK-CAT-001";
protected override string Name        => "Human-readable name";
protected override string Recommendation => "What to do instead.";
protected override InspectionResult Inspect(T model, Rule rule) { ... }
```

`DefaultSeverity` defaults to `TraceLevel.Error` if not overridden. `IsEnabledByDefault` defaults to `true`. `DocumentationLink` defaults to `null`. `ConfigureParameters` is a no-op unless overridden.

---

## Related pages

- [Development: Architecture and Invocation Flow](./Development-Architecture-and-Invocation-Flow-of-UiPath-Workflow-Analyzer-Rules.md)
- [Development: Your First Hello World Custom Rule](./Development-Your-First-Hello-World-Custom-Rule.md)
- [Development: Logging](./Development-Logging.md)
