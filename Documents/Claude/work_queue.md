# Work queue: DebugTools   (updated 2026-12-03 02:09)
Next IDs: Q024 · S001 · W008 · D023 · T002 · B001 · L004 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- G3, redefined by Sean 2026-12-03 00:41: "start the template v1.2 migration (skill repo-migration), README included, using C:\Users\snb10\Desktop\GitHubRepos\IVSG\Errata\MATLAB\Templates as the pattern. Plan first; I'll make the branch." README: keep DebugTools' layout, Templates README as a content checklist only (D012). Claude: survey + change list MC1–MC12 (plan only, posted in the 01:02 message; no writes to code). Approved 01:18 (D013); Q014: B at 01:20 (D014); Q015: A at 01:55 (D015). Branch `claude/2026-12-03-DebugTools-template-v1.2` (from 52a7bc4). Written 02:03, uncommitted: MC1, MC2, MC5 (demo), MC8, MC9 (README), MC10 (style_exceptions.md), MC11 (CLAUDE.md), MC12 (demo revision entry). Dropped: MC3, MC4, MC6, MC7. Code Analyzer: no issues in the demo. Added 02:17–02:28: W002 (newest-release lookup, D019), the timeQueryNTPserver name fix and three comment fixes. T001 passed 02:32. Committed and pushed 02:35 on the branch (Q019: Yes). Release work (Q022: A, Q023: A, same branch): W007, W004 and W003's fig_num part written and tested hidden 2026-12-03, finished by 12:08; next: Sean commits, pushes, Squash and merge, release.

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- W005 [P1] GitHub rate limit: find the newest release without using up the API's 60 requests/hour per network address (a classroom of ~40 laptops shares one budget; students who start late get the error after 2–3 tries; once in an exam on 2026-12-03). Sean, 02:27: items 1 and 4 (cache, fall back to installed) "basically are the same thing, given how the autoInstaller works"; "Items 2 and 5 look promising"; "the hard part with that test: not tripping the limit by doing the test in incorrect ways." Try: (5) read the tag from the redirect of `https://github.com/<owner>/<repo>/releases/latest` (a web page, not the API; guess: not under the 60/hour limit), then (2) ETag conditional requests to the API (a 304 reply should not count). Test plan, to keep from tripping the limit: read `https://api.github.com/rate_limit` (free) before and after every test that touches GitHub and print `remaining`; set a budget (e.g. at most 5 API calls per test run) and stop the run if `remaining` < 20; test (5) first, since it should leave `remaining` unchanged; for (2), one priming request, then conditional requests must leave `remaining` unchanged; parsing tested offline on saved replies; never loop requests; tests run in a separate hidden MATLAB (matlab -batch), one at a time. Also to confirm (Claude's reading 02:23): in the installer, the fallback to an installed release is in the offline branch (~lines 380–390), while in the online branch a refused request errors (~line 1738). Where the fix goes: `fcn_DebugTools_findLatestGitHubRelease`, its INTERNAL copy in `fcn_DebugTools_autoInstallRepos`, the release check, the demo; reaches students only after a release and each repo's Installer/ copy is replaced. Own branch, after the migration is committed — done when: (5) and/or (2) work, tested with `remaining` printed before and after, and copied into the installer — links: D019, W004, Q018
- W006 [P2, priority to confirm; design A, D020] Demo as a menu (Sean, 02:31: "the debugTools demo list is very long. Let's hold off on trying to get through that entire thing now. See the menu system approach for doing demos used by CarMesh3D's script_demo file ... lets us select functions on change ... Or, we can build out a simple, quick switch case menu system - this allows Claude to bypass the user input UI and run automatically."). Pattern read 02:31: CarMesh3D's `script_demo_CarMesh3D.m` lines 156–217 build a struct array (MenuChar, Text, FunctionSubmission) for `fcn_DebugTools_menuManageSelections`. Proposal: each demo section becomes a local function; one EDIT HERE list (key, title, function, needsUserInput); a setting `demosToRun` = [] opens the menu, a list or 'all' runs those with no prompts (sections needing input() skipped), so `matlab -batch` can run it — done when: Sean picks demos from a menu, and Claude can run every non-interactive demo hidden — links: Q020, T001
- W001 [P2] README: sections for the ~17 functions that have none (e.g. isOnlineByPing, isThisComputerOnline, testRepoForRelease, menuManageSelections), in the README's own style (KIT-D050) — done when: every fcn_DebugTools_* has a section — links: D012
- W003 [P3] (fig_num part done 2026-12-03, see Done) Left: `Classes` is not in the demo's ProjectFolders (as before), so `class_DebugFlags` is not on the path after the demo's setup — done when: Sean decides whether it belongs there
*Scan findings are not W-items yet, by Sean's instruction (D002: "Do not yet make any tasking items from the scan"; D009). Sean's goals, in his order:*
- Goal 1 (after G3): the staged skill fixes, which include the installer's old online check (D008).
- Goal 2: rescan the IVSG repos with the same scripts, "this time to identify work items" (D002); then make W-items from `Documents/Documentation_DebugTools_usageAcrossRepos.md` section 7 and the rescan.
- Goal 3: "bring the repo into consistent usage with the rulesets ... creating test cases, formatting, etc." (D002).
- Goal 4: "redo argument handling in all functions to allow either positional arguments ... or name-value arguments", to be discussed function by function (D002); with it, the MATLAB-version (versioning) documentation (D009).
- Later: README content (W001); its layout stays (D012, KIT-D050).

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*

### Tests to run
*T-step ranges and the design file they are in.*

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- (none open; the installer's online check was fixed by W007, 2026-12-03)

## Parked / Someday
- (moved to W005, 2026-12-03 02:27) GitHub API rate limit. Set aside there: a token from an environment variable (5000/hour; helps only Sean's own auto-testing, never given to students; Claude never handles tokens). Sean, 02:18: "I've hit that rate limit MANY times when testing this repo, especially with auto-testing." Sean, 02:23, on falling back to an installed release: "already baked into the autoInstaller. It's actually what the student's code did, automatically (and correctly) thereby letting the student finish the exam."

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean Brennan, 2026-12-03 ~02:08) "Q017 - no need to ask approval for minor doc fixes such as this" → proposed layer: global (Questions from Claude: minor doc fixes are done and reported, not asked) (D017)
- L002 (Sean Brennan, 2026-12-03 02:37) "For commits, please poste the commit messages in a cut/paste box in the chat. Saves a LOT of time." → proposed layer: skill git-workflow §1 (every commit message, ready or committed, also posted in the chat in a code block). Made a project rule in CLAUDE.md (Git) at Sean's request, 02:40. Also from 02:40: "Sean handles Git operations (see rules). Were rules vague?" → kit review: the mode names and who commits (Q021, 02:40 message).
- L003 (Sean Brennan, 2026-12-03 02:47) "we'll be doing so many of these, that a suggestion is just to have a separate folder for completed pushes, and just move them there. It is not a good idea to blanket authorize deletions of any sort, so moves save verification steps and delay." → proposed layer: skill git-workflow §1 (after a push, the message file moves to `commits\<Repo>\pushed\`, not the Recycle Bin). Applied here from 02:47.
- (kit review note, 02:43) Claude Code always prompts for changes to `.claude\settings*.json`, in every mode; batch permission changes into one edit. Sean, 02:45: "it's what we want."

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
- 2026-12-03 Q012 (00:45): kit folder named; it holds no README template. Superseded by Q013.
- 2026-12-03 Q013 (00:59, D012): keep DebugTools' README layout; Templates README as content checklist; missing required sections become style exceptions.
- 2026-12-03 Q014: A (01:18, D013), then B (01:20, D014): no bootstrap in DebugTools, recorded MUST 6 exception; rest of MC1–MC12 approved.
- 2026-12-03 Q015: A (01:55, D015): no Installer/ in DebugTools; the source, not a recipient.
- 2026-12-03 Q016: A (02:07, D016): four read/write allow rules added to `.claude/settings.local.json`; active from the next session.
- 2026-12-03 Q017 (~02:08, D017): README line 7 fixed to `-->` without asking (minor doc fix, L001). The title was never hidden; Claude's 02:03 reading was wrong.
- 2026-12-03 Q022: A (02:55, D022): tonight's release = migration merge + W007 + W004 + W003; target ~04:15.
- 2026-12-03 Q011: yes (02:47), as a move, not a deletion (L003): `commit_message_DebugTools_2026_12_03_0234_PASTE_THIS.txt` (commit 6cac2a0) moved to `commits\DebugTools\pushed\`. The 0002 file it first asked about was already gone.
- 2026-12-03 Q021: A (02:41, D021): git mode is now owner commits; Sean does every git operation that changes something.
- 2026-12-03 T001c PASSED (02:32, Sean): "The script_demo runs end-to-end now. It's still slow, and requires user entry, but no need to test it further now." Closes T001. Q019: Yes, Q020: Yes (A, both in one) at 02:34 (D020).
- 2026-12-03 Q018 (02:27): rate limit made W005 [P1], on its own branch after the migration.
- 2026-12-03 Q023: A (~02:56): the release work goes on the same unmerged branch `claude/2026-12-03-DebugTools-template-v1.2`.
- 2026-12-03 W007 (release blocker, D008, D022): the installer's INTERNAL online check now matches `fcn_DebugTools_isThisComputerOnline`: Java's isReachable is reported only; web reads, then a real ping on every OS (`fcn_INTERNAL_isOnlineByPing`, Windows needs "TTL=") decide. Tested hidden (matlab -batch, `Project_DebugTools\scratch\claudeRun_testOnlineChecks.m`): the internal copy lifted into a scratch file gives a logical true in printout and fast modes; its ping answers for 127.0.0.1; both standalone test scripts PASSED. Note: 192.0.2.1 (a documentation-only address) answers on this network, so it cannot be used as an "offline" test.
- 2026-12-03 W004: `script_test_fcn_DebugTools_installDependencies` asks GitHub for the newest release once at the top (one API request) and builds the flag name from it. PASSED hidden, run from `Project_DebugTools\scratch\installTest` (never the repo: the test deletes `<current folder>\Utilities`) with a do-nothing `pause`; installed DebugTools_2026_11_17.
- 2026-12-03 W003 (fig_num part): `fig_num` → `figNum` in the demo (10 uses, directoryStringQuery and breakArrayByNans sections). Code Analyzer clean on the demo and the test script.
- 2026-12-03 W002 (02:17, D019): the demo's install section asks GitHub for the newest release instead of the dead `Releases/` zip link; Code Analyzer clean; to be confirmed by T001b.
