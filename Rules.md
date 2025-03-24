# **Workflow Analyzer Rules Index**

This page provides a list of **custom Workflow Analyzer rules** included in this project, along with their descriptions and scope. Click on a rule to view detailed documentation.

---

## **📌 Usage Rules**
| **Rule ID**                                | **Rule Name**                          | **Scope** | **Description**                                                     |
| ------------------------------------------ | -------------------------------------- | --------- | ------------------------------------------------------------------- |
| [CPM-USG-000](./Rule-Usage-CPM-USG-000.md) | **ShouldStop Activity Presence Check** | Project   | Ensures at least one **ShouldStop** activity exists in the project. |

<!--

## **📌 Usage Rules**
| **Rule ID**                                | **Rule Name**                          | **Scope** | **Description**                                                      |
| ------------------------------------------ | -------------------------------------- | --------- | -------------------------------------------------------------------- |
| [CPM-USG-000](./Rule-Usage-CPM-USG-000.md) | **ShouldStop Activity Presence Check** | Project   | Ensures at least one **ShouldStop** activity exists in the project.  |
| CPM-USG-001                                | **Avoid Empty Sequences**              | Workflow  | Flags **empty sequence containers** that may indicate missing logic. |
| CPM-USG-002                                | **Restrict MessageBox in Production**  | Activity  | Prevents use of **MessageBox** activity in **production workflows**. |

---

## **📌 Naming & Best Practices Rules**
| **Rule ID** | **Rule Name**                   | **Scope** | **Description**                                                           |
| ----------- | ------------------------------- | --------- | ------------------------------------------------------------------------- |
| ST-NMG-001  | **Variables Naming Convention** | Activity  | Ensures variable names follow a **consistent pattern** (e.g., CamelCase). |
| ST-NMG-002  | **Enforce Argument Naming**     | Workflow  | Requires arguments to use **descriptive and standardized names**.         |
| ST-NMG-003  | **Limit Variable Name Length**  | Activity  | Warns if **variable names exceed** a predefined length.                   |

---

## **📌 Performance & Security Rules**
| **Rule ID**  | **Rule Name**                   | **Scope** | **Description**                                                    |
| ------------ | ------------------------------- | --------- | ------------------------------------------------------------------ |
| CPM-SEC-001  | **Check Hardcoded Credentials** | Activity  | Detects **hardcoded passwords or sensitive values** in workflows.  |
| CPM-SEC-002  | **Validate SecureString Usage** | Activity  | Ensures sensitive data is **handled securely** using SecureString. |
| CPM-PERF-001 | **Optimize Delay Activities**   | Activity  | Flags excessive **Delay activities** that may affect performance.  |

-->
---

### **🛠️ How to Use These Rules**
- The rules are **integrated into UiPath Studio’s Workflow Analyzer**.
- You can **enable/disable specific rules** from the **Project Settings > Workflow Analyzer**.
- Click on a rule ID to read **detailed documentation and recommendations**.

🚀 **For setup instructions, see:** [Installation & Setup](./Operate-Installation-and-Setup.md)

---

This format provides a **clean, structured, and easy-to-navigate** rules index for your **GitHub Wiki**! 🚀
