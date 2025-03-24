# 🧾 Markdown Structure & Terminology Reference

This reference defines the structural terms used in DigitalOcean-style and GitHub Wiki tutorials. Use this guide to maintain consistent and readable formatting.

---

## 🔠 Headings

| Term             | Markdown Syntax        | Purpose                                           |
| ---------------- | ---------------------- | ------------------------------------------------- |
| **H1**           | `#`                    | Document title (only one per file)                |
| **H2**           | `##`                   | Main sections (Introduction, Prerequisites, etc.) |
| **H3**           | `###`                  | Subsections within H2                             |
| **H4**           | `####`                 | Avoid unless multiple needed under an H3          |
| **Step Heading** | `## Step n — <Gerund>` | Numbered procedural section title                 |

---

## 🔢 Lists

| Term               | Markdown Syntax        | Description                                                |
| ------------------ | ---------------------- | ---------------------------------------------------------- |
| **Numbered List**  | `1.`, `2.`, etc.       | Ordered steps or actions                                   |
| **Unordered List** | `-`, `*`, or `+`       | Non-sequential items or options                            |
| **Nested List**    | Indented under parent  | Subpoints or additional info                               |
| **Flat List**      | Top-level bullets only | Parallel items with no implied order                       |
| **Checklist**      | `- [ ]` or `- [x]`     | GitHub-compatible checkbox lists (e.g., for task tracking) |

---

## 💬 Text Formatting

| Term           | Markdown Syntax         | Use Case                              |
| -------------- | ----------------------- | ------------------------------------- |
| **Bold**       | `**text**`              | Labels, UI elements, emphasis         |
| *Italic*       | `*text*`                | Introduce technical terms             |
| `Inline Code`  | `` `text` ``            | Commands, file paths, flags           |
| **Code Block** | Triple backticks + lang | Multi-line commands or code examples  |
| **Blockquote** | `>`                     | Notes, tips, warnings (can be styled) |

---

## 🧱 Structural Patterns

| Term                     | Description                                                             |
| ------------------------ | ----------------------------------------------------------------------- |
| **Procedural Step**      | A section that starts with `Step n — Gerund`, includes actions + output |
| **Verification Section** | Section to confirm outcomes without system changes                      |
| **Instruction Block**    | Bolded label (e.g. `**Open Settings**`) with supporting explanation     |
| **Visual Section**       | Contains an image and descriptive caption                               |
| **Callout Block**        | Styled with `> [!NOTE]`, `> [!TIP]`, etc. (DigitalOcean custom)         |
| **Environment Block**    | Labeled code for multiple machines (`[environment second]`, etc.)       |

---

## ✅ Quick Usage Rules

- **Use H2 for main steps**, H3 for subsections, avoid H4 unless necessary
- **Always number procedural steps**
- **Use bolded phrases instead of H4s for instructions**
- **Use nested bullets for detail**
- **Only use checkboxes in GitHub-specific workflows**

