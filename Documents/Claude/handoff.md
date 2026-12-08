# Handoff — 2026-12-08 3:1x AM ET
Was doing: the records after the 2:50 AM restart (D063 ← Q090–Q093). Branch mode is back (Sean's kit update merged as e3d9210, PR #24). This branch, `claude/2026-12-08-DebugTools-records` (Claude's, from origin/main e3d9210), holds: CLAUDE.md (Git "In plain words" line now branch mode; Related repos names the shared requests mailbox), work_queue.md (W028, W029, L014, Q094, ledger), decisions.md (D063), this handoff.
Kit requests answered (receipts in `C:\Users\snb10\Desktop\Claude\Requests\_Kit\`): REQ__Kit_W037 → W028, Taken, after B012 and W025 (Q091: B); REQ__Kit_W041 → W029, Taken: 4 `//C:/` deny rules found in the git-ignored `.claude\settings.local.json` (a Grep had missed them, L014); replacement lines for Sean to paste in `C:\Users\snb10\Desktop\Claude\Project_DebugTools\scratch\neveropen_deny_rules_2026-12-08.md`.
Running now: nothing.
Next step:
1. After Sean merges this branch: B012 (Q086: A) on a new `claude/` branch from origin/main. Scan the IVSG root (`C:\Users\snb10\Desktop\GitHubRepos\IVSG`, read only, excluding `Utilities\`) for calls to `fcn_DebugTools_extractPlotFormatFromString` and the strings they pass, from a hidden MATLAB `claudeRun_` script (MATLAB-native `dir('**/*.m')` + `fileread`, L004), not Grep. Then repro, fix (error, or a warning if a caller would break), tests.
2. W025 (Q085: A), then W028 (Kit W037), W026 (Q087: B), W027 as Sean picks (B013 is a small first pick).
3. W029: after Sean pastes the deny rules, check with a made-up path, then add `Done:` to the receipt.
Open questions: Q094 (send the Kit a request to settle its W010, pushed\ folder for commit files; Q069/Q070 wait on that). The installed git-workflow skill says used commit files are "never moved"; this repo's L003/L011 (move to pushed\) stay in force here.
Waiting on the user: the merge of this branch; the deny-rule paste (W029); Q094.
Gotchas: a Grep or Glob skips git-ignored files: read settings files directly (L014). Branch from origin/main only after Sean's branches that change `.claude/settings.json` are merged, or the working copy goes back to the old rules (Q093).
Commit message: `C:\Users\snb10\Desktop\Claude\Project_DebugTools\commits\DebugTools\commit_message_DebugTools_2026_12_08_0312_PASTE_THIS.txt` (committed by Claude on this branch).
