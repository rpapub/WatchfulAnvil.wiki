> [!CAUTION]
> Content needs proof-reading.

# How to Raise a Custom Workflow Analyzer Rule Request

Requirements for a custom rule must enable the developer to implement it efficiently. Implementation challenges directly influence requirements gathering.

The intended outcome of the analysis must also be captured early in the rule’s lifecycle to ensure alignment among stakeholders.

## Why a Formal Rule Request Process Matters

Static code analysis must detect the intended code smells and report them with the correct severity level.

Custom rules are built using the UiPath internal activities SDK—not the textual content of `.xaml` files. Therefore, the exact activity, workflow, or code smell must be clearly defined for the rule developer.

To support this, a custom GitHub issue template is available at:
[.github/ISSUE_TEMPLATE/uipath-studio-custom-workflow-analyzer-rule-request.yml](https://raw.githubusercontent.com/rpapub/WatchfulAnvil/refs/heads/main/.github/ISSUE_TEMPLATE/uipath-studio-custom-workflow-analyzer-rule-request.yml)

A sample UiPath project is mandatory. Without it, implementation is infeasible due to the undocumented nature of rule development, which often requires significant refactoring and debugging.

## 2. Sources of Rule Ideas

Ideas from rules can come from

- existing rulesets in other technologies
- ITSec and governance requirements
- UiPath project code review checklists
- UiPath Community input
- ongoing tasks like migration from "legacy" to "Windows"


## 3. Where to Submit a Request

[Submit a Rule Request](https://github.com/rpapub/WatchfulAnvil/issues/new?template=uipath-studio-custom-workflow-analyzer-rule-request.yml)

## 4. Required Fields: What to Include and Why

Every field is chosen to support **clarity, completeness, and actionability** — both for the requestor (to express intent) and for the implementer (to build the rule correctly). It's structured enough to avoid ambiguity, yet flexible enough to handle a wide range of rule types.

### 🆔 `rule_id_and_title`
**Why:**
Every custom rule in UiPath needs a **unique identifier** and a **readable title**. This becomes part of the rule metadata and is referenced in logs, documentation, and analyzer output.

### 🎯 `rule_objective`
**Why:**
Defines the **"why"** behind the rule — what problem it's solving, or what behavior it enforces. Crucial for justifying the rule and aligning it with coding standards, governance, or business goals.

### 🧩 `rule_scope`
**Why:**
Custom rules in UiPath can target **project-level**, **workflow-level**, or **activity-level** elements. This field forces requestors to be precise about where the rule applies, which directly impacts rule design and feasibility.

### 📂 `rule_category` + `specify if other`
**Why:**
Categorizing rules helps with **organizing, filtering**, and understanding the broader purpose (e.g., security vs. readability). The "Other" option ensures flexibility for edge cases or future categories.

### ⚙️ `rule_logic`
**Why:**
Captures the **"how"** — the logical conditions, patterns, or structures the rule must detect. This is essential input for whoever implements the rule in code (C#).

### 🚨 `severity_level`
**Why:**
UiPath Workflow Analyzer rules must specify a severity: **Error**, **Warning**, or **Info**. This influences how Studio handles violations — e.g., blocking publishing.

### 🚫 `known_exceptions`
**Why:**
Real-world code often has edge cases. This field allows requestors to define **intentional exceptions**, so rules don’t falsely flag acceptable patterns.


### 💬 `message_template`
**Why:**
Defines the **user-facing message** shown when a rule is violated. A clear, helpful message makes the rule easier to understand and act on.


### ✅ `test_criteria`
**Why:**
Concrete pass/fail examples help ensure that the rule behaves as expected — this is key for testing and validation, especially in QA pipelines.

### 👥 `additional_stakeholders`
**Why:**
Captures who else should be informed or consulted — useful for governance, handoffs, and reviews.

### 📎 `sample project + confirmation checkbox`
**Why:**
Attaching a UiPath project is **mandatory**, since rules are based on structure and behavior of activities. Without a sample, rule development would be speculative.
The checkbox enforces this as a non-negotiable requirement.

## 5. Review & Triage Process

The requirements need to be aligned with the stakeholders, especially regarding the default error level. Added rules will influence the overall assessment of the code quality, and the distinction between ERROR and WARNING might even need customization for different stakeholders.
