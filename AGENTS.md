# AI 開發指南

這份位於根目錄的檔案是本 repository 共用的 AI 開發政策。它定義**何時**使用各個工作流程；skill 則定義**如何**執行。若明確的任務要求縮小或擴充本指南的範圍，以該要求為準。

## 工作分流

建立 Issue 之前，先選定路線。每條路線由下方「步驟」組成。

### 步驟

每個步驟都能手動執行。有安裝 [mattpocock/skills](https://github.com/mattpocock/skills) 時，使用「skill」欄的 skill。沒有安裝時，照「做法」欄執行。不要因為缺少 skill 就跳過步驟。使用者沒有要求時，不要自行安裝 skill。

| 步驟 | 做法 | 產出 | skill |
|---|---|---|---|
| 釐清需求 | 一次問一個問題，只問真正不確定的地方。每個問題附上建議答案。能從程式碼查到的事，不要問使用者。 | 已確認的目標、範圍、驗收條件與決策 | `grill-with-docs` |
| 寫成規格 | 把已確認的結論寫成一個可直接實作的 GitHub Issue。寫明目標、範圍、驗收條件與不在範圍內的事。 | 一個 GitHub Issue | `to-spec` |
| 拆分工作 | 只在一個 Issue／PR 裝不下時使用。把工作拆成可以各自 merge 的子 Issue，並寫明相依關係。 | 多個子 Issue | `to-tickets` |
| 診斷 bug | 1. 建立重現方式。2. 縮小範圍。3. 列出假設。4. 加入觀測。5. 找出根本原因。6. 確認正確行為。假設與已確認的原因分開記錄。 | 重現方式、根本原因、正確行為 | `diagnosing-bugs` |
| Triage | 確認 Issue 的內容成立；bug 要先重現。替 Issue 分類。資訊不足時，提出具體的問題。依 [`docs/agents/triage-labels.md`](docs/agents/triage-labels.md) 套用 label。 | 已分類的 Issue | `triage` |
| 實作 | 依 Issue 實作。行為改變時，先新增或更新測試。執行相關檢查。 | 通過檢查的變更 | `implement` |
| 審查 | 開 PR 之前，在同一個 worktree 啟動一個新的 Review agent。Review agent 檢查 diff 的正確性與範圍。Review agent 只回報問題。實作 agent 修正問題。見「Agent 分工」。 | 審查過的 diff | `code-review` |

### 路線

- 新功能、重要需求不明確：釐清需求 → 寫成規格 → 拆分工作（只在需要時；每個子 Issue 交給新的 agent）→ 實作 → 審查。
- 新功能、需求明確：檢查相關程式碼 → 寫成規格 → 實作 → 審查。
- Bug、原因與正確行為都明確：檢查相關程式碼 → 寫成規格 → 實作 → 審查。合理時加入回歸測試（regression test）。
- Bug、原因不明：診斷 bug → 寫成規格 → 實作 → 審查。
- 外部或他人提出的 Issue：Triage → 套用 `ready-for-agent` → 實作 → 審查。

Triage 主要用於他人建立的 Issue。Agent 在「寫成規格」或「拆分工作」步驟建立的 Issue，已經可以直接實作，不需要再 triage。

判斷方式：不知道**要做什麼** → 釐清需求；知道**要做什麼** → 寫成規格 → 實作；不知道 **bug 為什麼發生** → 診斷 bug；明確的 bug → 寫成規格 → 實作；外部 Issue → Triage；工作量過大 → 拆分工作。

### Agent skills 設定

本樣板已經預先完成 `/setup-matt-pocock-skills` 的設定。不需要再執行這個 skill。

- Issue tracker：GitHub Issues。見 [`docs/agents/issue-tracker.md`](docs/agents/issue-tracker.md)。
- Triage label：使用預設的 5 個 label。見 [`docs/agents/triage-labels.md`](docs/agents/triage-labels.md)。
- Domain docs：single-context。見 [`docs/agents/domain.md`](docs/agents/domain.md)。

## 修改檔案之前

- 檢查目前的 branch 與工作目錄狀態。一般專案工作應從最新的 `main` 開始，並在編輯前建立任務 branch 或 worktree。
- 有附上 Issue 時先閱讀。閱讀 `README.md`、`docs/architecture.md` 與相關 ADR，並檢查相關的實作與測試。
- 較大的工作在編輯前先說明預期成果、可能修改的檔案、做法、風險與驗證方式。遵守使用者明確設定的核准界線。
- 若 Issue 或規格（spec）留下未決定、且會實質影響行為、資料正確性、使用者體驗、架構、資安、付款或真實交易、刪除、API 行為或向下相容性的重要選擇，應停在規劃階段，用淺白的繁體中文詢問使用者。低風險、可回復的實作選擇可直接決定，不必打斷。

## GitHub 優先工作流程

`main` 保持為穩定的整合 branch。規劃中的工作依照以下流程：

`Issue → branch 或 worktree → 規劃 → 實作 → 驗證 → commit 與 push → pull request → review 與 CI → merge`

- 實作前先建立可直接實作的 Issue，寫清楚目標、範圍與可觀察的驗收條件。Agent 建立的 Issue 標題與內文所有段落預設使用繁體中文（台灣用語），包含「寫成規格」建立的 Issue 與「拆分工作」建立的子 Issue。正式技術識別名稱保留英文。既有的英文 Issue 不需改寫；直接與說英文的外部貢獻者溝通時使用英文。
- Branch 名稱要能看出用途，例如 `feat/export-report` 或 `fix/timezone-boundary`。
- 變更聚焦在對應的 Issue，並在 PR 中記錄重要的使用者可見或架構上的取捨。
- 執行相關檢查；行為改變時新增或更新測試，並回報無法執行的檢查。
- 在開 PR 之前，先把最新的 `main` 合併到 branch，再對最後一個 commit 執行專案的檢查（例如 lint 與測試）。檢查失敗時，先修正再開 PR。無法修正時，仍然開 PR，並列為需要使用者確認的項目。在 PR 寫出指令、結果與 commit。
- PR 內文使用 [`.github/pull_request_template.md`](.github/pull_request_template.md) 的段落。不要改用 skill 提供的格式。
- 在 PR 中連結 Issue。依「Merge」段落的條件 merge。
- 若是尚未建立預設 branch 的初始（bootstrap）repository，可依需要直接建立基準內容；之後的一般工作改用 branch 與 PR。

## Agent 分工

「實作 agent」是負責實作 Issue 的 agent。「Review agent」是負責「審查」步驟的 agent。

- 一個 agent 只實作一個 Issue。
- 「拆分工作」可以建立多個子 Issue。負責拆分的 agent 不實作這些子 Issue。每個子 Issue 交給一個新的 agent 實作。
- 實作時若發現 Issue 範圍外的問題，建立新的 Issue。不要把這個問題的修正放進目前的 PR。
- 實作 agent 在同一個 worktree 啟動一個新的 Review agent。使用不繼承上下文的 subagent，或新的 agent 工作階段。
- Review agent 不繼承實作過程的上下文，只讀 Issue 與 diff。
- Review agent 只回報問題，不修改檔案。實作 agent 依回報修正問題。
- 開 PR 時，實作 agent 在 PR 內文的「Review 問題與修正」段落，記錄 Review agent 回報的問題與修正方式。

## Merge

從實作到 merge 一次做完。正常流程只有一個停頓點：開 PR 後等 CI。

- 實作、審查、修正、commit、push 與開 PR 之間，不要停下來詢問是否繼續。
- 例外：「修改檔案之前」段落規定要先詢問的重要選擇，以及使用者明確設定的核准界線。

### 停頓點

開 PR 後，執行「merge 的步驟」。CI 還在執行，或有「需要使用者確認的項目」時，停下來並結束這一輪工作。把所有事項放在同一次回報：

1. PR 連結與 CI 目前的狀態。
2. 需要使用者確認的項目，以及每一項的確認方式。沒有時寫「無」。
3. 說明：使用者回覆「好了」，代表 CI 已經完成，而且列出的項目都已經確認。

使用者回覆後，從「merge 的步驟」第 1 步開始。步驟都通過時直接 merge，不要再詢問。

CI 已經通過，而且沒有需要確認的項目時，不需要停下來。直接 merge。

### 需要使用者確認的項目

有下面任一情況時，使用者確認後才能 merge：

1. 變更需要用 Excel 等桌面程式或真實資料驗證。Agent 自己已經驗證過時，也要列出。
2. 工作需要修改兩個以上的 repo。在每個 PR 寫出 merge 的順序。
3. 有檢查失敗而且無法修正，或有檢查無法執行。
4. 沒有完成審查。
5. 有 Review 問題沒有修正。
6. PR 內文的「還沒驗證」段落不是「無」。
7. Issue 有 `ready-for-human` label，或使用者要求先看過 PR。

CI 完成的自動通知不代表使用者已經確認。收到通知時，若有還沒確認的項目，不要 merge。

開 PR 後又 push 新的 commit 時：

1. 讓 Review agent 審查新的 commit。只合併 `main` 而且沒有衝突時，不需要再審查。
2. 使用者的確認只適用於當時的 commit。若新的 commit 影響已經確認的項目，把這個項目改回還沒確認，並在下一次停頓點重新列出。

### merge 的步驟

使用下面的 REST API 指令。雲端工作階段可能不能使用 GitHub 的 GraphQL API，這時 `gh pr checks` 與 `gh pr merge` 會失敗。

1. 取得 PR 最後一個 commit 的 SHA 與 merge 狀態：

   ```bash
   gh api repos/<owner>/<repo>/pulls/<PR> --jq '[.head.sha, .mergeable_state] | @tsv'
   ```

   若狀態是 `dirty`（有衝突）或 `behind`，把最新的 `main` 合併到 PR 的 branch，並解決衝突。重新執行檢查並 push，然後重新執行第 1 步。若不確定衝突要保留哪一邊，停下來並回報。有衝突時，GitHub 不會執行 PR 的 CI，所以要先處理衝突。

2. 查詢這個 commit 的 CI 結果：

   ```bash
   gh api "repos/<owner>/<repo>/actions/runs?head_sha=<SHA>&per_page=100" --jq '.workflow_runs[] | [.id, .name, .event, .status, .conclusion] | @tsv'
   ```

3. 依 CI 結果決定下一步：
   - 全部是 `completed`，而且結論是 `success`、`skipped` 或 `neutral`：執行第 4 步。
   - 有 workflow 還沒完成：在「停頓點」停下來。收到 CI 完成的通知，或使用者回覆後，從第 1 步重新開始。
   - 沒有任何結果：先看 `.github/workflows/`。若沒有 workflow 會在這個 PR 自動執行，執行第 4 步。若有，視為還沒完成。使用者針對同一個 commit 回覆後，仍然沒有結果時，視為 CI 無法執行，停下來並回報。「好了」不能取代 CI 結果。使用者告知問題已經排除後，push 一個空的 commit 來觸發 CI，然後從第 1 步重新開始。
   - 其他結果，而且原因是這次的變更：修正問題、重新執行檢查並 push，然後從第 1 步重新開始。修正 2 次後仍然失敗時，停下來並回報。
   - 其他結果，而且是其他原因（例如帳單或 runner 問題）：停下來並回報。使用者告知問題已經排除後，用 `gh api -X POST repos/<owner>/<repo>/actions/runs/<run id>/rerun` 重新執行 CI，然後從第 1 步重新開始。
4. 依第 1 步的 merge 狀態決定下一步：
   - `clean`，而且沒有還沒確認的項目：執行第 5 步。
   - `clean`，但有還沒確認的項目：在「停頓點」停下來。
   - `unknown`：GitHub 還在計算。等 10 秒，再執行第 1 步一次。若仍是 `unknown`，停下來並回報。
   - 其他狀態（例如 `blocked`、`unstable`）：停下來並回報。有 admin 權限的帳號可能略過 branch protection，所以不要嘗試 merge。
5. 執行 merge：

   ```bash
   gh api -X PUT repos/<owner>/<repo>/pulls/<PR>/merge -f merge_method=merge -f sha=<SHA>
   ```

   `sha` 讓 GitHub 只在 PR 的最後一個 commit 仍是這個 SHA 時才 merge。

6. 回報結果給使用者。若 GitHub 拒絕 merge，回報原因，不要改用其他方式強制 merge。

## 用量控制

- 不要輪詢 CI 或 PR 的狀態（反覆查詢）。不要用 sleep 迴圈、`gh pr checks --watch` 或 `gh run watch`。輪詢會佔住工作階段並消耗資源。
- 一個 Issue 使用一個工作階段。PR merge 後，結束這個工作階段。下一個 Issue 使用新的工作階段。
- Review agent 完成一輪審查後就結束。不要待命或持續監看。
- 保持 context 精簡。只讀這項任務需要的檔案與 diff。

## 溝通

- 與使用者的一般對話（包含「釐清需求」步驟）使用簡潔、具體、淺白的繁體中文（台灣用語）。用淺白的語言提出深入的問題。
- 有幫助時使用技術術語。Git、Branch、PR、API、Database、SQL、CI 等常見術語不需強行翻譯。
- 對話、Issue、PR、commit message、程式註解與文件，都依 [`docs/communication-style.md`](docs/communication-style.md) 撰寫。這份規範改寫自 ASD-STE100 的結構規則：一句一個重點、限制句長、用主動語態、步驟用編號清單、同一個概念固定用同一個詞。

## 設計與實作

- 遵循既有的架構、命名、格式與相依套件，除非任務本身要改變它們。以符合驗收條件的最小且一致的變更為原則；避免無關的重構與新增相依套件。
- 行為、設定方式或介面改變時更新文件。持久的架構決策依 `docs/adr/` 的格式記錄。
- 中英並列的文件（`CLAUDE.md`、`README.md`、`docs/`）修改時，中文與英文兩區必須同步更新。`AGENTS.md` 只有繁體中文，不需要加上英文。

## 機密與本機資料

- 憑證、token、金鑰、密碼與填好值的 `.env` 檔不得進入 Git、log 或範例。`.env.example` 只放名稱與安全的佔位值；真實值放在核准的機密儲存處或本機環境。
- 產生的資料、快取、建置產出與特定機器的設定不要 commit，除非專案把該產出視為原始碼。
- 若在工作目錄或歷史紀錄中發現機密，立即停止並回報，不要複製或重述其內容。

## 完成

交回工作前，檢查 diff、執行適用的驗證，並總結變更內容、測試結果與限制。不要動到與任務無關的使用者變更。
