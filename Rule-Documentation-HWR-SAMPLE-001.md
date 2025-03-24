# **HWR-SAMPLE-001 - Null Operation**

**Rule ID:** HWR-SAMPLE-001
**Scope:** Project

---

## **Description**
The **Debugger Attachment Wait Rule** is a **no-operation (noop)** rule and does not evaluate the contents of the project or flag any errors. It's primarily used for **debugging custom rules** during development and troubleshooting.

---

## **Recommendation**
This rule is **enabled by default** and should only be deployed during **active rule development or debugging sessions**.

### **Why is this important?**
🛠️ Helps developers **verify build** and deployment processes.
🧪 Facilitates **getting started documentation**.

### **How to Use It**
1. Inspect the rule **Workflow Analyzer settings**.
2. Explore the URL.

---

## **Modifying the Rule**

- Change the rule ID or description
- Tweak the rule's DefaultErrorLevel to TraceLevel.Error or TraceLevel.Warning or TraceLevel.Info
- Edit the RecommendationMessage or DocumentationLink

### **Steps to Inspect in UiPath Studio**
1. Open **Project Settings**.
2. Go to the **Workflow Analyzer** tab.
3. Locate **HWR-SAMPLE-001 - Null Operation**.

---

This rule is ideal for **internal testing** and should be excluded from production environments. 🧩
