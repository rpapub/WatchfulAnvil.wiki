
# 📦 NuGet Publishing Guide (via GitHub Actions)

This page describes how NuGet packages are published automatically from this repo using GitHub Actions, GitVersion, and MyGet.

---

## ✅ Overview

Publishing is fully automated and runs via the [`publish.yml`](https://github.com/rpapub/WatchfulAnvil/blob/develop/.github/workflows/publish.yml) workflow.
Packages are pushed to **MyGet** feeds based on the current Git branch or tag.

---

## 🔁 Branch-to-Feed Mapping

| Branch/Tag                      | Feed                       | Purpose            |
| ------------------------------- | -------------------------- | ------------------ |
| `feature/*`, `fix/*`, `develop` | `-alpha` feed              | CI / Preview       |
| `release/*`                     | `-beta` feed               | Release Candidates |
| `main` or tags like `v1.2.3`    | Production (`stable`) feed | Stable Releases    |

This logic is implemented in [`build-settings.json`](https://github.com/rpapub/WatchfulAnvil/blob/develop/build-settings.json) and parsed by PowerShell in the workflow.

---

## 🔐 API Key Configuration

- The API key used for publishing is stored securely as an **organization secret**:
  ```
  RPAPUB_MYGET_API_KEY
  ```
- It is created in MyGet as:
  ```
  GITHUB_ACTIONS_RPAPUB_MYGET_API_KEY
  ```
- Scope: `feed:read`, `feed:write`
- Used in the workflow via `${{ secrets.RPAPUB_MYGET_API_KEY }}`

---

## 🛠 Files Involved

| File                                                                                                                    | Purpose                                            |
| ----------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------- |
| [`publish.yml`](https://github.com/rpapub/WatchfulAnvil/blob/develop/.github/workflows/publish.yml)                     | Publishes `.nupkg` files to the correct MyGet feed |
| [`build-and-version.yml`](https://github.com/rpapub/WatchfulAnvil/blob/develop/.github/workflows/build-and-version.yml) | Builds and packages the project                    |
| [`build-settings.json`](https://github.com/rpapub/WatchfulAnvil/blob/develop/build-settings.json)                       | Stores feed URLs and naming conventions            |

---

## 📥 Artifact Handling

- NuGet packages are created in the [`build-and-version.yml`](https://github.com/rpapub/WatchfulAnvil/blob/develop/.github/workflows/build-and-version.yml) workflow
- Output folder: `./nupkg/`
- Artifacts are uploaded using [`actions/upload-artifact`](https://github.com/actions/upload-artifact)

---

## 🚀 Publish Triggering

Publishing occurs automatically when:

- `build-and-version.yml` completes successfully (via `workflow_run`)
- or manually via **GitHub Actions > Run workflow** on [`publish.yml`](https://github.com/rpapub/WatchfulAnvil/actions/workflows/publish.yml)

The actual branch or tag determines the feed.

---

## 🧪 Testing

To test the publish process without a real push:

1. Push to a `feature/test-publish-*` branch
2. Confirm that the `.nupkg` gets published to the `-alpha` feed
3. Check MyGet dashboard for result

Here's a clear and developer-friendly **caveat** section you can add to the wiki or documentation, explaining the `workflow_run` behavior with `types: completed`:

---

## ⚠️ Caveat: `publish.yml` must exist on the default branch to be triggered

The [`publish.yml`](https://github.com/rpapub/WatchfulAnvil/blob/develop/.github/workflows/publish.yml) workflow is triggered by:

```yaml
on:
  workflow_run:
    workflows: ["Build and Version"]
    types:
      - completed
```

This means:

- It is **not triggered directly by a branch push**, but by the completion of the `Build and Version` workflow.
- GitHub runs the `publish.yml` workflow using the **default branch (e.g. `main`)**, **not** the branch that triggered the original build.
- **Important**: The `publish.yml` workflow file itself must already exist on the **default branch**, or GitHub will **not trigger it at all**—even if `develop` ran the build successfully.
- Without adjustments, the `checkout` step in `publish.yml` would pull code from `main`, which could mismatch the build artifact.

### ✅ Why this isn't an issue in this repo

- **We avoid checking out source code in `publish.yml`**
- The workflow only downloads the build artifact (`nupkg`) and publishes it
- Feed selection and logic is based on metadata from the original triggering commit (`head_sha`), not the code content

### 🧠 If code checkout is ever needed

Add this to `publish.yml` to ensure the correct commit is checked out:

```yaml
- name: Checkout correct source
  uses: actions/checkout@v4
  with:
    ref: ${{ github.event.workflow_run.head_sha }}
```

This checks out the **exact commit** that triggered the build—even though `publish.yml` is executed from `main`.
