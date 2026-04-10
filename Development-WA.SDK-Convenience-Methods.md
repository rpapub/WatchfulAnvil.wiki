# WatchfulAnvil SDK — Convenience Methods

The SDK exposes four groups of helpers that reduce boilerplate inside rule classes: annotation tag filters, result factories, annotation helpers, and the rule logger.

---

## Annotation tag filters

Declared as properties on the rule class. `Inspect` is only called when the filters pass — the rule author writes no guard code.

| Property | Semantics | Example |
|---|---|---|
| `RequiresAnyTag` | OR — at least one tag present | `new[] { "@module", "@unit" }` |
| `RequiresAllTags` | AND — all tags must be present | `new[] { "@unit", "@deprecated" }` |

Both default to `null` (no filter — `Inspect` always called). When both are set, `RequiresAllTags` is evaluated first.

```csharp
// Inspect is only called for workflows annotated @unit
protected override string[] RequiresAnyTag => new[] { "@unit" };

// Inspect is only called for workflows annotated @module OR @pipeline
protected override string[] RequiresAnyTag => new[] { "@module", "@pipeline" };
```

For anything more complex (nested AND/OR, cross-model conditions) write a guard in `Inspect` using `AnnotationReader` directly.

Annotation is resolved automatically per scope:
- `ActivityRule` → `activity.AnnotationText`
- `WorkflowRule` → `workflow.Root?.AnnotationText`
- `ProjectRule` / `SummaryRule` → no annotation source; filter is always skipped (tags are not meaningful at project scope)

---

## InspectionResult factories

Defined on `AnalyzerBase` (inherited by every rule class). All are `protected static`.

| Method | Returns | When to use |
|---|---|---|
| `Pass()` | `{ HasErrors = false }` | Rule passed — no violation |
| `Fail(rule, string message)` | `{ HasErrors = true, … }` | Single violation message |
| `Fail(rule, IList<string> messages)` | `{ HasErrors = true, … }` | Multiple violation messages |
| `Info(string message)` | `{ HasErrors = false, ErrorLevel = Info, … }` | Informational output without flagging a violation |

`Fail` copies `rule.RecommendationMessage` and `rule.DefaultErrorLevel` automatically — the same values the rule author declared as `Recommendation` and `DefaultSeverity`.

```csharp
protected override InspectionResult Inspect(IWorkflowModel workflow, Rule rule)
{
    if (someCondition)
        return Fail(rule, "Workflow is missing required argument 'out_Status'.");

    return Pass();
}
```

Vendor equivalent (without SDK):

```csharp
return new InspectionResult
{
    HasErrors             = true,
    RecommendationMessage = rule.RecommendationMessage,
    Messages              = new List<string> { "Workflow is missing required argument 'out_Status'." },
    ErrorLevel            = rule.DefaultErrorLevel
};
```

---

## AnnotationReader

Defined in `WatchfulAnvil.Sdk.Common`. Parses `@tag` and `@tag:VALUE` directives from UiPath annotation text. All matching is case-insensitive. Tokenizes on whitespace and newlines.

> Not available in the `net461` target. Argument-level annotations also require `XamlArgumentParser` — see [XamlArgumentParser](./Development-WA.SDK-XamlArgumentParser.md).

### Core string-level methods

| Method | Purpose |
|---|---|
| `HasTag(annotation, "@unit")` | True if `@unit` token is present |
| `GetTagValue(annotation, "@domain-model")` | Returns `"TYPE"` for `@domain-model:TYPE`, or `null` |
| `IsSuppressed(annotation, ruleId)` | True if `@suppress:RULE-ID` matches |
| `IsNoCheck(annotation)` | True if `@nocheck` is present (suppresses all rules) |
| `IsViolates(annotation, ruleId)` | True if `@violates:RULE-ID` matches (test corpus ground truth) |

### Model-aware overloads

Pass the model directly instead of extracting the annotation string manually:

| Overload | Reads from |
|---|---|
| `IsSuppressed(IActivityModel, ruleId)` | `activity.AnnotationText` |
| `IsSuppressed(IWorkflowModel, ruleId)` | `workflow.Root.AnnotationText` |
| `IsSuppressed(XamlArgumentInfo, ruleId)` | `arg.Annotation` |
| `IsNoCheck(IActivityModel)` | `activity.AnnotationText` |
| `IsNoCheck(IWorkflowModel)` | `workflow.Root.AnnotationText` |

### Annotation tag vocabulary

| Tag | Format | Meaning |
|---|---|---|
| `@suppress:RULE-ID` | `@tag:VALUE` | Suppress a specific rule on this element |
| `@nocheck` | `@tag` | Suppress all rules on this element |
| `@violates:RULE-ID` | `@tag:VALUE` | Explicitly declares an expected violation (test corpus) |
| `@unit`, `@module`, `@pipeline`, etc. | `@tag` | Domain classification read by Cpmf rules |
| `@domain-model:TYPE` | `@tag:VALUE` | Domain model type name read by `PipelineDomainModelRule` |

### Typical suppress guard

Place this at the top of every `Inspect` method to honour per-element opt-outs:

```csharp
protected override InspectionResult Inspect(IWorkflowModel workflow, Rule rule)
{
    if (AnnotationReader.IsNoCheck(workflow) || AnnotationReader.IsSuppressed(workflow, Id))
        return Pass();

    // ... inspection logic ...
}
```

---

## RuleLogger

Defined in `WatchfulAnvil.Sdk.Common`. Appends timestamped entries to a file. Primarily used by the diagnostic tap rules but available to any rule.

| Method | Purpose |
|---|---|
| `Log(label, data, filePath)` | Appends `HH:mm:ss \| label: data` to `filePath`; expands `%TEMP%` and other env vars |
| `LogAndReturn(label, data)` | Calls `Log` with the default path and returns `Pass()` |
| `FormatArguments(IEnumerable<IArgumentModel>)` | Returns a readable summary of argument names, directions, types, and expressions |

The `filePath` parameter accepts environment variable syntax:

```csharp
// In ConfigureParameters:
rule.Parameters.Add("LogFile", new Parameter
{
    Key = "LogFile", DefaultValue = @"%TEMP%\my-rule.log", Value = @"%TEMP%\my-rule.log",
    LocalizedDisplayName = "Log file path"
});

// In Inspect:
var logFile = rule.Parameters["LogFile"]?.Value ?? @"%TEMP%\my-rule.log";
RuleLogger.Log("MyRule", workflow.DisplayName, logFile);
```

`LogAndReturn` is a shortcut for simple diagnostic rules that only log and never report a violation:

```csharp
protected override InspectionResult Inspect(IWorkflowModel workflow, Rule rule)
    => RuleLogger.LogAndReturn("WorkflowName", workflow.DisplayName);
```

---

## Related pages

- [Development: Vendor API vs WatchfulAnvil SDK](./Development-WA.SDK-Vendor-vs-WatchfulAnvil-SDK.md)
- [Development: Architecture and Invocation Flow](./Development-Architecture-and-Invocation-Flow-of-UiPath-Workflow-Analyzer-Rules.md)
- [Development: Logging](./Development-Logging.md)
