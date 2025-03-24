
# Internal Governance: Teams & Permissions on GitHub Free

> This page documents how the **Watchful Anvil** project manages access, roles, and permissions under the limitations of the **GitHub Free for Organizations** plan.


## Plan Constraints (GitHub Free)

The GitHub Free plan for organizations includes:
- Unlimited collaborators and repositories
- Per-repository **role-based permissions**
- Individual access control on a per-repo basis

However, the following features are **not available**:
- Organization-wide teams with inherited repository access
- Required team-based reviews via `CODEOWNERS`
- Fine-grained branch protection linked to teams

## Governance Model: Scoped and Minimal Access

The project follows a governance model based on **minimal permissions**, **explicit role separation**, and **per-repository configuration**.

### 1. **No Organization-Wide `wa-*` Teams**
- No `wa-*` teams are created at the organization level.
- All access assignments are explicitly scoped to the `WatchfulAnvil` repository.

### 2. **Global Role Separation**
| Role     | Scope               | Intended For            | Capabilities                    |
| -------- | ------------------- | ----------------------- | ------------------------------- |
| `Owner`  | Organization-wide   | Core maintainers        | Full administrative privileges  |
| `Member` | Repository-specific | Individual contributors | Role-based permissions per repo |

### 3. **Repo-Scoped Teams (Optional Use)**
If team structures become necessary, the following team names are reserved for **repo-level use only**:

| Team Name        | Purpose                       | Permission | Scope                     |
| ---------------- | ----------------------------- | ---------- | ------------------------- |
| `wa-maintainers` | Manage configuration, merges  | `Maintain` | `WatchfulAnvil` repo only |
| `wa-triage`      | Triage issues and discussions | `Triage`   | `WatchfulAnvil` repo only |
| `wa-reviewers`   | Review pull requests          | `Write`    | `WatchfulAnvil` repo only |

## Wiki Access Constraints

> [!IMPORTANT]
> Wiki edit rights are governed solely by individual repository permissions. Contributors require `Write` or `Admin` access to edit wiki content.

As a workaround, the project can maintain documentation in a separate repository and use GitHub Actions to synchronize content with the wiki automatically.

## Access Assignment Process

Contributor permissions are assigned directly per repository:

| Role         | Assignment Method                                    |
| ------------ | ---------------------------------------------------- |
| Maintainer   | Added individually with `Maintain` or `Admin` rights |
| Contributor  | Granted `Write` access to repository                 |
| Issue Triage | Assigned `Triage` access for issue management        |

Assignments are reviewed periodically to ensure appropriate scoping and contributor alignment.


## Role Documentation

- `CONTRIBUTING.md` – Defines contributor roles and responsibilities  
- Wiki (this page) – Documents permission strategy and constraints  
- `CODEOWNERS` – Lists **individual usernames** for PR review suggestions (no teams)


## Future Considerations

In the event of a migration to a paid plan (e.g., GitHub Team or Enterprise), the project may adopt:

- Team-managed repository access  
- Team-based `CODEOWNERS` enforcement  
- Automated branch protection rules with team-based reviews
