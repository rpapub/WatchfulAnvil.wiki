# wip

```mermaid
sequenceDiagram
    autonumber
    actor Dev as Developer
    participant VS as Visual Studio (Debugger)
    participant Studio as UiPath Studio
    participant WA as Workflow Analyzer
    participant Rule as Custom Rule DLL
    participant SDK as UiPath SDK Model

    Dev->>VS: Attach to Studio
    Dev->>Studio: Run "Analyze"
    Studio->>WA: Start analysis
    WA->>Rule: Invoke Inspect(...)
    Rule->>SDK: Traverse IProject/IWorkflow/IActivity
    alt Violation found
        Rule-->>WA: InspectionResult(messages)
        WA-->>Studio: Report diagnostics
        Studio-->>Dev: Show warnings/errors
    else No issue
        Rule-->>WA: OK
        WA-->>Studio: No findings
    end
```

```mermaid
graph LR
    subgraph IDE[Visual Studio]
      SRC[Rule Source Code] --> BUILD[Build DLL]
    end

    subgraph Studio[UiPath Studio]
      CFG[Workflow Analyzer Config]
      ERR[Error List]
    end

    subgraph Runtime[Analyzer Runtime]
      RULEDLL[Custom Rule DLL]
      API[UiPath.Activities.Api]
      MODEL[In-memory Model<br/>IProject/IWorkflow/IActivity]
    end

    BUILD -->|copy/deploy| RULEDLL
    CFG --> RULEDLL
    RULEDLL --> API --> MODEL
    RULEDLL -->|InspectionResult| ERR
```

```mermaid
classDiagram
    direction LR
    class IProjectModel {
      +Workflows : IEnumerable~IWorkflowModel~
      +Dependencies : IEnumerable~Package~
    }
    class IWorkflowModel {
      +Name : string
      +Arguments : IEnumerable~IArgumentModel~
      +Root : IActivityModel
    }
    class IActivityModel {
      +DisplayName : string
      +Type : string
      +GetChildren() IEnumerable~IActivityModel~
    }
    class IVariableContainer {
      +Variables : IEnumerable~IVariableModel~
    }
    class IIfElseModel {
      +Then : IActivityModel?
      +Else : IActivityModel?
    }
    class ITryCatchModel {
      +TryBlock : IActivityModel?
      +Catches : IEnumerable~ICatchModel~
      +FinallyBlock : IActivityModel?
    }

    IProjectModel --> IWorkflowModel : contains *
    IWorkflowModel --> IActivityModel : root
    IActivityModel <|.. IIfElseModel
    IActivityModel <|.. ITryCatchModel
    IActivityModel <|.. IVariableContainer
```

```mermaid
flowchart TD
    A[Edit rule code] --> B[Build DLL]
    B --> C{Deploy}
    C -->|Global Rules folder| D[Studio loads on start]
    C -->|NuGet dependency| D
    D --> E[Open test project]
    E --> F[Attach VS debugger]
    F --> G[Run Analyze]
    G --> H[Breakpoints hit]
    H --> I[Inspect SDK objects<br/>Immediate/Watch]
    I --> J{Findings?}
    J -->|Yes| K[Return InspectionResult]
    K --> L[Diagnostics in Studio]
    J -->|No| M[Return OK]
    L --> N[Refine rule]
    M --> N
    N --> A
```

```mermaid
sequenceDiagram
    autonumber
    participant Dev as Developer
    participant VS as Immediate Window
    participant Rule as Rule (paused)
    participant SDK as UiPath SDK Model

    Dev->>VS: Evaluate helper call (e.g. Resolve+Dump)
    VS->>Rule: Execute helper in context
    Rule->>SDK: Map identifier -> model node
    SDK-->>Rule: IActivityModel (target)
    Rule-->>VS: Print type, props, SourceLocation
    Dev->>VS: context.AddViolation(rule, node, "msg")
```
