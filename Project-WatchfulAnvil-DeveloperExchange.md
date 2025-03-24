# Developer Exchange

> [!IMPORTANT]
> LLMs can generate code, but they can’t validate it. Vibe-coded workflows need **deterministic, explainable, and enforceable** static analysis to ensure quality, safety, and governance. Watchful Anvil delivers exactly that.

[Why Vibe-Coded Code Still Needs Static Code Analysis →](https://github.com/rpapub/WatchfulAnvil/wiki/Project-WatchfulAnvil-Why-Vibe-Coded-Code-Still-needs-Deterministic-Validation)

## More motivation for this project

- <details><summary>shift left: balance the needs of developers and governance</summary><p align="center">
  <img src="https://github.com/user-attachments/assets/620eb8d2-5c8a-43a3-947f-0fab6efae188" alt="Dev and Gov" width="80%"></p></details>
- transfer from other static code analysis tools into LowCode
- education and shining example
- after test-driven-development my next logical step is static code analysis:
  - teastability requires good code
    @see:[slides UiPath Community event #77](https://www.slideshare.net/slideshow/zukunftssicheres-rpa-testing-methoden-und-praxisbeispiele/270162555#77)
  - good code requires static code analysis
  - great static code analysis requires custom rules
    - and, given the [importance of units in the testing pyramid #10](https://www.slideshare.net/slideshow/zukunftssicheres-rpa-testing-methoden-und-praxisbeispiele/270162555#10), must target units of work with specific rules

# Ready for contributions

Fork the repository and receive:

- monorepo with scripts, build pipelines, and documentation (v1.0)
- created with the rule developer in mind

Contributions or in-house fork: Suited for annual targets.

# Product project management

<details><summary>WatchfulAnvil, like a UiPath Studio library, contributing to RPA Development and Operations, is best pictured having its own lifecycle.</summary><p align="center">
  <img src="https://github.com/user-attachments/assets/84d666b0-5c51-4f2d-9966-24d7c84ce43f" alt="RPA DevOps and WatchfulAnvil" width="80%"></p></details>

GitHub front and center, with:

- [Discussions](https://github.com/orgs/rpapub/discussions?discussions_q=is%3Aopen+label%3A%22good+first+issue%22)
- [Issues](https://github.com/rpapub/WatchfulAnvil/issues?q=label%3A%22good%20first%20issue%22)
- [Kanban board](https://github.com/orgs/rpapub/projects/3/views/1)
- [Wiki](https://github.com/rpapub/WatchfulAnvil/wiki)
  - Knowledgebase articles [Index](./KB-Knowledgebase-Index)
- [Issue Template](https://github.com/rpapub/WatchfulAnvil/issues/new?template=uipath-studio-custom-workflow-analyzer-rule-request.yml)
- rule documentation links in repository wiki (e.g. [Rule-Documentation-HWR-SAMPLE-001](./Rule-Documentation-HWR-SAMPLE-001))
- [GitHub Actions](https://github.com/rpapub/WatchfulAnvil/actions)
  - Build:
    - dlls for `net461`, `net6.0`, `net8.0`
    - nupkg
    - installer (v1.0)
  - Publish:
    - GitHub Releases
    - MyGet feeds
      - [watchful-anvil-alpha](https://www.myget.org/gallery/watchful-anvil-alpha)
      - [watchful-anvil](https://www.myget.org/gallery/watchful-anvil)

# Notable findings

Overcoming the sparse documentation:

- [Development How to Explore the UiPath Activities Api SDK using Visual Studio](./Development-How-to-Explore-the-UiPath-Activities-Api-SDK-using-Visual-Studio)
- <details> 
  <summary>Rule code to log avtivities into a file</summary>
  <pre>19:13:19 | RootContainer: Main
  19:13:19 | ActivityRule: Multiple Assign
  19:13:19 | ActivityTap: DisplayName=Ignored Activities, Type=ActivityModel, Children=1, Vars=0, Props=2, Args=0, Toolbox=Sequence,   SupportsRefs=False, HasId=True, Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityTap: DisplayName=Assign, Type=ActivityModel, Children=0, Vars=0, Props=2, Args=2, Toolbox=Assign, SupportsRefs=False, HasId=True,   Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityPropertyExpr: DisplayName=DisplayName, Expression=Process\Process.xaml - Invoke Workflow File
  19:13:19 | ActivityTap: DisplayName=Teardown, Type=ActivityModel, Children=1, Vars=0, Props=2, Args=0, Toolbox=Sequence, SupportsRefs=False,   HasId=True, Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ParentActivity: Sequence
  19:13:19 | InvalidArgumentName: Name=result, Type=OutArgument(njl:JObject), Reason=Must start with out_, Annotation=
  19:13:19 | RootContainer: Main
  19:13:19 | ParentActivity: Sequence
  19:13:19 | ActivityTap: DisplayName=If global variabl errorType, Type=IfElseModel, Children=2, Vars=0, Props=2, Args=1, Toolbox=If,   SupportsRefs=False, HasId=True, Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityTap: DisplayName=Then, Type=ActivityModel, Children=1, Vars=0, Props=2, Args=0, Toolbox=Sequence, SupportsRefs=False, HasId=True,   Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityTap: DisplayName=Multiple Assign, Type=ActivityModel, Children=3, Vars=0, Props=2, Args=0, Toolbox=MultipleAssign,   SupportsRefs=False, HasId=True, Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityTap: DisplayName=<null>, Type=ActivityModel, Children=0, Vars=0, Props=2, Args=2, Toolbox=AssignOperation, SupportsRefs=False,   HasId=True, Annotation=<none>, UiPathActivityTypeId=<null>
  19:13:19 | ActivityArguments: <no arguments>
  19:13:19 | ActivityArguments: Names=[Out:To variable, In:Set value] | Details=[Out:To variable:0, Culture=neutral, PublicKeyToken=null; In:Set   value:0, Culture=neutral, PublicKeyToken=null]
  19:13:19 | ActivityPropertyExpr: DisplayName=Id, Expression=InvokeWorkflowFile_1
  19:13:19 | ActivityArguments: <no arguments>
  19:13:19 | RootContainer: Main</pre>
  </details>

  - [sample code](https://github.com/rpapub/WatchfulAnvil/blob/feature/CPRIMA-development/src/CPRIMA.WorkflowAnalyzerRules/Rules/Tap/TapWorkflowRule.cs)
- XAML parsing and annotations
  - provide metadata about the workflow: Die the developer intend tis workflow to be a unit, a module, or something else?
  - in my personal styleguide units-of-work have a argument guideline that differs from modules, and the rule can check for that
- project.json deserialization
  - provide access to outputType, name and dependencies
- advanced build scripts:
  - dynamically add "developer dependencies" to project.json

This repo, ready to fork, makes any reverse engineering of low-resolution YouTube videos unnecessary.


# Social Media

- [@ignore Support for my custom naming rule](https://www.linkedin.com/posts/cprima_procrastinating-uipath-activity-7329526314380500993-XcDp?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [inspection techniques for hashtag#UiPath workflows via custom Workflow Analyzer rules](https://www.linkedin.com/posts/cprima_uipath-xaml-workflowanalyzer-activity-7330381751141167104-lYK2?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [🎯 Why I'm thinking about inline suppression for hashtag#UiPath hashtag#WorkflowAnalyzer rules](https://www.linkedin.com/posts/cprima_inline-suppression-of-custom-workflow-analyzer-activity-7332918465260888064-Ku6E?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [🚀 Pushing the Boundaries of UiPath Workflow Analyzer](https://www.linkedin.com/posts/cprima_pushing-the-boundaries-of-uipath-workflow-activity-7335455180454350849-ip4P?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [Exploring hashtag#UiPath Studio Workflow Analyzer Custom Rules -- with Purpose](https://www.linkedin.com/posts/cprima_uipath-unitsofwork-activity-7336179958777610240-lvcO?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [🚨 Vibe Coding Requires Smarter RPA Tooling](https://www.linkedin.com/posts/cprima_vibe-coding-requires-smarter-rpa-tooling-activity-7338001113146699776-INI9?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)
- [🤖 Working on the Future of AI-Driven Automation Governance](https://www.linkedin.com/posts/cprima_rfc-discussion-agentic-development-driven-activity-7338867755841990656-_OzM?utm_source=share&utm_medium=member_desktop&rcm=ACoAADOMDzQBK00WfRieSiPDTf9ppuYVJlJJo4o)

Follow or connect with me [linkedin.com/in/cprima/](https://www.linkedin.com/in/cprima/)

# Next Steps

You want to participate? Great! Fork, build, raise issues, and contribute!

You have an opinion or question? Open a [GitHub Discussion](https://github.com/orgs/rpapub/discussions) or comment on existing one.

Want to follow the project? Star the repository [WatchfulAnvil](https://github.com/rpapub/WatchfulAnvil/), engage with the [Issues](https://github.com/rpapub/WatchfulAnvil/issues?q=is%3Aissue) or comment on [LinkedIn posts](https://www.linkedin.com/in/cprima/).

