# AI 輔助專案範本 / AI-Assisted Project Template

> 本文件中英並列：上半為繁體中文，下半為英文，兩者內容相同。修改時請同步更新兩區。
>
> This document is bilingual: Traditional Chinese first, English below, with the same content. Update both sections together.

[繁體中文](#繁體中文) | [English](#english)

## 繁體中文

這是一個以 GitHub 為核心、供人員與 AI coding agent 共同開發專案的起始範本。內容包含輕量的貢獻流程、Issue 與 pull request 表單、入門用的 CI 檢查，以及避免把憑證與本機執行資料放進 Git 的指引。

### 從這個範本建立專案

1. 在 GitHub 開啟此 repository，選擇 **Use this template → Create a new repository**，設定新 repository 的擁有者、名稱、可見性與其他選項。
2. Clone 新的 repository，並用編輯器或 coding agent 開啟。
3. 執行初始化腳本。見下方「初始化 GitHub 設定」。
4. （選用）安裝 AI skills。見下方「AI skills（選用）」。
5. 建立一個 **Project bootstrap** Issue，說明專案目的、使用者、選定的技術堆疊與第一個交付成果。
6. 請 coding agent 閱讀 `AGENTS.md`、本 README、`.github/` 與 `docs/`，檢查 repository 後，先提出針對此專案的修改建議再動手編輯。
7. 依專案需求調整 `.gitignore`、`.env.example`、`docs/architecture.md` 與 `.github/workflows/ci.yml`。Python 專案可以從 `docs/ci-examples/python.yml` 開始。開始開發功能前，先加入測試與該技術堆疊的品質檢查。
8. Review 並 merge bootstrap pull request，之後透過 Issue 與 pull request 進行功能開發。

如果 GitHub 沒有顯示 **Use this template**，擁有者可以在 **Settings → General → Template repository** 啟用。

### 初始化 GitHub 設定

在新 repo 的目錄執行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup-repo.ps1
```

這個腳本會做兩件事：

1. 建立 Issue 範本與 triage 用到的 label。已經存在的同名 label 會更新顏色與說明。
2. 開啟「merge 後自動刪除 branch」。

需要先安裝 [GitHub CLI](https://cli.github.com/)，並登入有 admin 權限的帳號。腳本可以重複執行。在 macOS 或 Linux，先安裝 PowerShell 7，再把 `powershell` 換成 `pwsh`，並移除 `-ExecutionPolicy Bypass`。

### AI skills（選用）

`AGENTS.md` 的工作流程可以搭配 [mattpocock/skills](https://github.com/mattpocock/skills) 使用。這些 skill 是選用的：沒有安裝時，agent 照 `AGENTS.md` 的文字步驟手動執行。

**安裝**

所有 agent 都使用同一個指令安裝。不使用 plugin。

1. 確認電腦已安裝 Node.js。
2. 執行下面的指令。把 `<agent>` 換成你的 agent，例如 `claude-code` 或 `codex`。省略 `-a <agent>` 時，CLI 會詢問。

   ```bash
   npx skills@latest add mattpocock/skills -g -a <agent>
   ```

3. CLI 詢問要安裝哪些 skill 時，至少選這些：`grill-with-docs`、`grilling`、`domain-modeling`、`to-spec`、`to-tickets`、`diagnosing-bugs`、`triage`、`implement`、`tdd`、`code-review`。

`-g` 會把 skill 安裝到使用者層級，不會寫進專案 repo。安裝的 skill 不會自動更新。要更新時，執行：

```bash
npx skills@latest update
```

**不需要執行 `/setup-matt-pocock-skills`**

本樣板已經在 `docs/agents/` 放好設定。再執行一次，可能會在 `CLAUDE.md` 多出一份重複的設定段落。

### 貢獻流程

規劃中的變更依照以下流程：

`Issue → branch 或 worktree → 規劃 → 實作 → 驗證 → commit 與 push → pull request → review 與 CI → merge`

`main` 保持為穩定的整合 branch。日常變更在任務 branch 上進行，並透過經過 review 的 pull request 合併。小變更同樣走 branch 與 review 流程；規劃與測試的份量依變更範圍調整。

使用 Issue 範本建立工作項目、錯誤回報與架構決策提案。在 pull request 中連結 Issue，讓需求與實作保持關聯。

Agent 建立 Issue 之前應先依 `AGENTS.md` 的工作分流判斷路線。Agent 對話預設使用淺白的繁體中文（台灣用語）；agent 建立的 GitHub Issue 預設使用繁體中文。

Agent 從實作一路做到開 PR，只在等 CI 時停一次。需要你確認的項目（例如要用 Excel 驗證的變更）會列在同一次回報。CI 完成，而且你確認完列出的項目後，回覆 agent「好了」。Agent 會檢查結果並 merge。詳細規則見 `AGENTS.md` 的「Merge」段落。

### Repository 導覽

- `AGENTS.md` — Claude Code、Codex 與人類貢獻者共用的 AI 開發政策。只有繁體中文，以減少 agent 每次讀取的內容。
- `CLAUDE.md` — Claude Code 的入口檔，會匯入 `AGENTS.md`。
- `.github/ISSUE_TEMPLATE/` — 工作項目、錯誤回報與架構決策提案表單。
- `.github/pull_request_template.md` — Review 問題與修正、驗證紀錄，以及還沒驗證的項目。
- `.github/workflows/ci.yml` — 入門用的空白字元檢查；專案的 formatter、測試、型別檢查與建置請加在這裡。
- `.gitattributes` — Windows 批次檔與 shell script 的換行格式。
- `.gitignore` — 排除常見的產生檔、本機設定、憑證與執行期資料。
- `.env.example` — 環境變數的名稱與安全佔位值；切勿放入真實機密。
- `scripts/setup-repo.ps1` — 建立 label，並開啟 merge 後自動刪除 branch。
- `docs/ci-examples/` — 選用的 CI 範例。GitHub 不會執行這個資料夾的檔案。
- `docs/architecture.md` — 目前系統的概觀，以及重要設計選擇的索引。
- `docs/adr/` — 重大架構決策的長期紀錄。
- `docs/agents/` — mattpocock/skills 的 issue tracker、triage label 與 domain docs 設定。
- `docs/communication-style.md` — AI 產出文字的寫作規範，改寫自 ASD-STE100 的結構規則。

### 範本維護

保持此 repository 不綁定特定技術堆疊。修改工作流程時，更新相關原始檔；若變更會影響新專案的初始化方式，也要更新本指南。中英並列的文件修改時，兩種語言要同步更新。使用 `v1.0.0` 這類 Git tag 標示新 repository 所使用的範本版本。

---

## English

A GitHub-first starting point for projects built by people and AI coding agents. It provides a lightweight contribution workflow, issue and pull request forms, a starter CI check, and guidance for keeping credentials and local runtime data out of Git.

### Start a project from this template

1. On GitHub, open this repository and select **Use this template → Create a new repository**. Choose the new repository's owner, name, visibility, and other settings.
2. Clone the new repository and open it in your editor or coding agent.
3. Run the setup script. See "Set up GitHub" below.
4. (Optional) Install the AI skills. See "AI skills (optional)" below.
5. Create a **Project bootstrap** issue describing the purpose, users, chosen stack, and first deliverable.
6. Ask the coding agent to read `AGENTS.md`, this README, `.github/`, and `docs/`; inspect the repository; then propose project-specific changes before editing.
7. Tailor `.gitignore`, `.env.example`, `docs/architecture.md`, and `.github/workflows/ci.yml` to the project. A Python project can start from `docs/ci-examples/python.yml`. Add tests and stack-specific quality checks before feature work.
8. Review and merge the bootstrap pull request, then begin feature work through issues and pull requests.

If GitHub does not show **Use this template**, an owner can enable it in **Settings → General → Template repository**.

### Set up GitHub

Run this command in the folder of the new repository:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup-repo.ps1
```

The script does two things:

1. It creates the labels that the issue templates and the triage workflow use. If a label with the same name exists, the script updates its color and description.
2. It turns on automatic deletion of a branch after the merge.

First install the [GitHub CLI](https://cli.github.com/) and sign in with an account that has admin rights. You can run the script again. On macOS or Linux, install PowerShell 7, replace `powershell` with `pwsh`, and remove `-ExecutionPolicy Bypass`.

### AI skills (optional)

The workflow in `AGENTS.md` can use [mattpocock/skills](https://github.com/mattpocock/skills). These skills are optional. If they are not installed, the agent follows the written steps in `AGENTS.md`.

**Install**

Use the same command for all agents. Do not use plugins.

1. Make sure that Node.js is installed.
2. Run the command below. Replace `<agent>` with your agent, for example `claude-code` or `codex`. If you omit `-a <agent>`, the CLI asks you.

   ```bash
   npx skills@latest add mattpocock/skills -g -a <agent>
   ```

3. When the CLI asks which skills to install, select at least `grill-with-docs`, `grilling`, `domain-modeling`, `to-spec`, `to-tickets`, `diagnosing-bugs`, `triage`, `implement`, `tdd`, and `code-review`.

The `-g` flag installs the skills at the user level. It does not write them into the project repository. Installed skills do not update automatically. To update them, run:

```bash
npx skills@latest update
```

**Do not run `/setup-matt-pocock-skills`**

This template already contains the configuration in `docs/agents/`. If you run the setup again, it can add a duplicate configuration section to `CLAUDE.md`.

### Contribution flow

For planned changes, use:

`Issue → branch or worktree → plan → implementation → validation → commit and push → pull request → review and CI → merge`

Keep `main` as the stable integration branch. Make routine changes on a task branch and merge them through a reviewed pull request. Small changes still follow the same branch and review path; the amount of planning and testing should match their scope.

Use the issue templates for tasks, bugs, and architecture decision proposals. Link the issue from the pull request so the intent and implementation stay connected.

Agents should follow the work routing (the "工作分流" section) in `AGENTS.md` before creating an Issue. Agent conversations default to plain Traditional Chinese (Taiwan usage); agent-created GitHub Issues default to Traditional Chinese.

The agent works from the implementation to the open pull request without a stop. It stops only one time, to wait for CI. The same report lists the items that you must confirm, for example a change that needs a check in Excel. When CI is complete and you have confirmed the listed items, reply "好了" (done) to the agent. The agent then checks the result and merges. For the full rules, see the "Merge" section of `AGENTS.md`.

### Repository guide

- `AGENTS.md` — shared AI development policy for Claude Code, Codex, and human contributors. It is in Traditional Chinese only, so that agents read less text in each session.
- `CLAUDE.md` — Claude Code entry point that imports `AGENTS.md`.
- `.github/ISSUE_TEMPLATE/` — task, bug, and architecture decision forms.
- `.github/pull_request_template.md` — review problems and fixes, validation record, and items that are not verified yet.
- `.github/workflows/ci.yml` — starter whitespace check; add the project's formatter, tests, type checks, and build here.
- `.gitattributes` — line endings of Windows batch files and shell scripts.
- `.gitignore` — common generated files, local configuration, credentials, and runtime data exclusions.
- `.env.example` — names and safe placeholders for environment variables; never put real secrets here.
- `scripts/setup-repo.ps1` — creates the labels and turns on automatic branch deletion after a merge.
- `docs/ci-examples/` — optional CI examples. GitHub does not run the files in this folder.
- `docs/architecture.md` — current system overview and pointers to important design choices.
- `docs/adr/` — durable records of significant architecture decisions.
- `docs/agents/` — issue tracker, triage label, and domain docs configuration for mattpocock/skills.
- `docs/communication-style.md` — writing rules for AI-written text, adapted from the structural rules of ASD-STE100.

### Template maintenance

Keep this repository stack-neutral. When changing the workflow, update the relevant source file and this guide if the change affects how a new project is bootstrapped. When editing a bilingual document, update both languages together. Use Git tags such as `v1.0.0` to identify template versions used by new repositories.
