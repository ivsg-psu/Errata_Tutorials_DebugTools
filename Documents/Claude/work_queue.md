# Work queue: DebugTools   (updated 2026-12-03 00:23)
Next IDs: Q012 · S001 · W001 · D012 · T001 · B001 · L001 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- (nothing for Claude) G3 (D002, D011): Sean makes the G3 branch in GitHub Desktop from `main` (19100a5) and brings in the skills and the README-formatting template staged in his other session. Done when: the skills and template are in the repo on that branch. Suggested branch name: `claude/2026-12-03-skills-readme-template`.

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
*No W-items yet, by Sean's instruction (D002: "Do not yet make any tasking items from the scan"; D009). Sean's goals, in his order:*
- Goal 1 (after G3): the staged skill fixes, which include the installer's old online check (D008).
- Goal 2: rescan the IVSG repos with the same scripts, "this time to identify work items" (D002); then make W-items from `Documents/Documentation_DebugTools_usageAcrossRepos.md` section 7 and the rescan.
- Goal 3: "bring the repo into consistent usage with the rulesets ... creating test cases, formatting, etc." (D002).
- Goal 4: "redo argument handling in all functions to allow either positional arguments ... or name-value arguments", to be discussed function by function (D002); with it, the MATLAB-version (versioning) documentation (D009).
- Later: README rewrite (D002: "Do not update the README yet").

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q011 (asked 2026-12-03 00:03, unnumbered then): may Claude move the pushed commit's message file to the Recycle Bin? File: `%USERPROFILE%\Desktop\Claude\Project_DebugTools\commits\DebugTools\commit_message_DebugTools_2026_12_03_0002_PASTE_THIS.txt` (commit 4241424, merged in PR #5). A: yes (the git rules' normal step after a push) · B: keep it.

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (not a B-item, by D008) `fcn_DebugTools_autoInstallRepos`, fcn_INTERNAL_isThisComputerOnline (~lines 1412–1489): Java decides and the ping is Windows-only, so offline Macs count as online in the installer. Fixed in the external function by 2c47ef0, not in this copy. Staged for the skill fixes.

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Done (last two weeks)
- 2026-12-02 Project set up from Claude_BrennanStarterKit (core, matlab) (D001).
- 2026-12-02 Q001: A (22:52, D004): fill in CLAUDE.md first.
- 2026-12-02 Q004: A, Q005: B (22:55–22:59, D005): branch `claude/2026-12-02-kit-setup`, updated from main.
- 2026-12-02 Q002: C (23:03, D006); Q006 superseded by D002; Q003 answered by D003 (IVSG root approved read-only).
- 2026-12-02 G1 (D002): scan of 120 repos → `Documents/Documentation_DebugTools_usageAcrossRepos.md`; CLAUDE.md rewritten from it. No work items made from the scan.
- 2026-12-02 G2 (D002): commit 2c47ef0 checked by reading: all 5 files present and as described; tests not re-run. Finding → Q008.
- 2026-12-03 Q007: A (00:02, D007): CLAUDE.md approved; committed 4241424, pushed.
- 2026-12-03 Q008: C (00:02, D008): installer's old online check left for the staged skill fixes.
- 2026-12-03 Q009: A (00:06, D010): merged at 00:21 as PR #5 (merge commit 19100a5, with Sean's follow-up commit ffe0a45).
- 2026-12-03 Q010: B (00:23, D011): Sean makes the G3 branch.
