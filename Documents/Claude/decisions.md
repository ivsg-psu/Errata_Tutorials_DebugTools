# Decisions: DebugTools
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-02 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-02 23:42 ET · Sean Brennan
Goals for the night and after, in Sean's words (shortened):
- G1: "scan, noting which ones use DebugTools, how it is used, which versions were used in other repos, and inconsistencies, versioning, etc. ... in the Documentation folder, ... a list of all repos scanned thus far that use DebugTools ... Once this is done, we can revisit Q002 with a goal to update CLAUDE.md to where there's less confusion and inconsistency at each session start." "Do not yet make any tasking items from the scan, other than updating the CLAUDE.md. We'll repeat the scan once skills are installed ..." "Do not update the README yet; this is part of a later task."
- G2: "quickly check the files brought over in the last commit" (testRepoForRelease, isThisComputerOnline and its test, isOnlineByPing and its test).
- G3: "pause, commit/merge, and start a new branch. There's some skills we need to install ... and as well a template to install for README formatting." (staged in another session)
- Near-term, after skills: "rescan folders, this time to identify work items"; "bring the repo into consistent usage with the rulesets ... creating test cases, formatting, etc."; "redo argument handling in all functions to allow either positional arguments (current approach) or name-value arguments. This may require discussion on how/where to do this, as this change may not be suited for all functions."
Purpose, in Sean's words: "helper functions that are commonly used for other repos ... handling basic I/O, installing utilities within repos, and hosting basic menu interfaces". The repo "was maintained by many students and Sean Brennan (professor), and so there are a large number of internal bugs, inconsistencies, lack of test cases, and code errors that require correction."
Why: set up DebugTools for work with Claude.
Affects: CLAUDE.md, Documents/Documentation_DebugTools_usageAcrossRepos.md, the order of work.

## D003 · 2026-12-02 23:42 ET · Sean Brennan
The IVSG root folder on this computer (path in CLAUDE.local.md, KIT-D010) approved for read-only scanning ("The root folder for repos to scan on this computer is here"). ← Q003
Why: to see where and how DebugTools is used.
Affects: CLAUDE.local.md (Approved folders).

## D004 · 2026-12-02 22:52 ET · Sean Brennan
First work in this repo: fill in CLAUDE.md. ← Q001: A
Why: it was the next step in the setup handoff.
Affects: CLAUDE.md.

## D005 · 2026-12-02 22:55–22:59 ET · Sean Brennan
Kit-setup branch named `claude/2026-12-02-kit-setup`, made by Sean, then "Updated branch from main" so it starts at origin/main (f03309b). ← Q004: A, Q005: B
Why: the kit starts each batch from the newest origin/main.
Affects: git history.

## D006 · 2026-12-02 23:03 ET · Sean Brennan
The first CLAUDE.md draft: "C" (rewrite parts); then superseded at 23:42 by D002: rewrite it from the usage scan. ← Q002: C, Q006 (superseded)
Affects: CLAUDE.md.

## D007 · 2026-12-03 00:02 ET · Sean Brennan
The rewritten CLAUDE.md is approved; commit and push the kit-setup branch. ← Q007: A
Affects: CLAUDE.md, branch claude/2026-12-02-kit-setup (commit 4241424).

## D008 · 2026-12-03 00:02 ET · Sean Brennan
Leave the old online check inside `fcn_DebugTools_autoInstallRepos` (Java decides; Windows-only ping) for now: "The fixes with the skills catch this and fix. It's staged for fix next." ← Q008: C
Why: the staged skill fixes (G3 and after) cover it.
Affects: Functions/fcn_DebugTools_autoInstallRepos.m (fcn_INTERNAL_isThisComputerOnline), every repo's Installer/ copy.

## D009 · 2026-12-03 00:02 ET · Sean Brennan
On `fcn_DebugTools_isOnlineByPing` being the first DebugTools function with name-value arguments (needs R2021a or later; README says R2020b): "Yes, it was the first. And we'll need to update the versioning documentation also. (don't add this as a task yet)".
Why: to be taken up with the README and name-value work, after the skills.
Affects: README.md (MATLAB version), the name-value goal in D002. No W-item yet.

## D010 · 2026-12-03 00:06 ET · Sean Brennan
Merge the kit-setup branch by pull request on GitHub. ← Q009: A
Done 00:21: PR #5, merged as a merge commit (19100a5), with Sean's follow-up commit ffe0a45 (handoff.md, work_queue.md).
Affects: main.

## D011 · 2026-12-03 00:23 ET · Sean Brennan
Sean makes the G3 branch himself in GitHub Desktop, then starts G3 (skills and README template from his other session). ← Q010: B
Affects: the next session's branch.

## D012 · 2026-12-03 00:59 ET · Sean Brennan
G3 is the template v1.2 migration (skill repo-migration), with `Errata\MATLAB\Templates` as the pattern (00:41: "start the template v1.2 migration (skill repo-migration), README included, ... Plan first; I'll make the branch."). For the README, in Sean's words (00:59): "keep DebugTools' existing README.md layout and style as the starting point - hundreds of students read it on GitHub, and a format change would confuse them. Use the Templates README only as a checklist of required CONTENT (skill repo-migration, reference row 16: Directories, Dependencies, release notes, files named actually exist, install instructions matching the current installer). Do not adopt its layout. Record any required section that the old layout lacks as a style exception (KIT-D030)." ← Q013 (README part; the 00:50 link to DebugTools itself meant its README layout)
Supersedes, for the README only: D002's "Do not update the README yet" and CLAUDE.md's "leave it alone until then".
Why: students read the README on GitHub; a new layout would confuse them.
Affects: README.md, Documents/Claude/style_exceptions.md (new), script_demo_DebugTools.m, Installer/ (new), CLAUDE.md (README line).

## D013 · 2026-12-03 01:18 ET · Sean Brennan
"Approve, Q014: A". The migration change list MC1–MC12 (01:02 message, amended 01:17: no `<details>` wrapper on the release notes, per KIT-D050) is approved. DebugTools' demo carries the IVSG BOOTSTRAP v1.2 block verbatim; the bootstrap installs the latest DebugTools release into Utilities/, and the repo's own folders, added after it, take precedence; a test keeps Installer/ and Functions/ copies of fcn_DebugTools_autoInstallRepos identical. ← Q014: A
Why: MUST 6 met with no exception and no wait for a template change.
Affects: script_demo_DebugTools.m, Installer/fcn_DebugTools_autoInstallRepos.m, Functions/script_test_fcn_DebugTools_autoInstallRepos.m, README.md, CLAUDE.md, Documents/Claude/style_exceptions.md.

## D014 · 2026-12-03 01:20 ET · Sean Brennan
"Q014 (B)". Supersedes D013's Q014 part (01:18, "Q014: A"); D013's approval of the rest of MC1–MC12 stands. DebugTools' demo does NOT carry the IVSG BOOTSTRAP block: it keeps a short setup of its own inside the template's layout (EDIT HERE settings, standard installer section), and the missing block is a recorded MUST 6 exception in Documents/Claude/style_exceptions.md. MC3 (bootstrap) and MC7 (Installer copy test) are dropped; MC4 is no longer needed (nothing installs into Utilities/). ← Q014: B
Why: (not given; Claude did not ask). Option B as offered at 00:51: "recorded MUST 6 exception, own short path setup".
Affects: script_demo_DebugTools.m, Documents/Claude/style_exceptions.md, README.md (install steps), CLAUDE.md.

## D015 · 2026-12-03 01:55 ET · Sean Brennan
No `Installer/` folder in DebugTools (MC6 and MC7 dropped): "Q015: (A) No. DebugTools is intended to be the source for all bootstrap an autoInstallRepos operations, not a recipient. It's the only exception. The VDCore library is an up-to-date example of usage." Recorded as a MUST 6 exception. ← Q015: A
Also (01:53): the branch `claude/2026-12-03-DebugTools-template-v1.2` is made; "the one already in Debug is quite close" (on templates: no clear must-use one yet).
Affects: Documents/Claude/style_exceptions.md, CLAUDE.md (Layout), README.md (Directories).

## D016 · 2026-12-03 02:07 ET · Sean Brennan
"Q016: A". Allow rules added to `.claude/settings.local.json` (git-ignored) for reading and writing only, nothing that runs code: Read under the IVSG root, `~/.claude/skills` and `_Kit`; Edit under `Project_DebugTools`. (WebFetch for github.com and raw.githubusercontent.com was already there.) Take effect in a new session. ← Q016: A
Why: stop repeated prompts in this session (permission log, KIT-D048).
Affects: .claude/settings.local.json.

## D017 · 2026-12-03 ~02:08 ET · Sean Brennan
"Q017 - no need to ask approval for minor doc fixes such as this". Claude fixes minor documentation errors (a broken comment marker, a typo, a wrong file name) without asking, and reports them in the message. ← Q017
Done: README.md line 7 `>` → `-->`. Correction: Claude's 02:03 reading was wrong; line 8's `<!-- PROJECT LOGO -->` already closed the comment, so the title and image were never hidden. The fix only makes the comment well-formed.
Affects: README.md, how Claude handles small doc fixes (L001).

## D018 · 2026-12-03 02:11 ET · Sean Brennan
Deny rules added to `.claude/settings.local.json`: no reading, under the IVSG root, of files named `PowerpointAccessCodesFor*` or anything in `StudentWork/`, `Submissions/` or `Rosters/` folders. Deny wins over the 02:09 Read allow for the IVSG root.
Why: private files (access codes, student work, rosters) in other IVSG repos stay closed to Claude during scans.
Affects: .claude/settings.local.json; the rescan (Goal 2).

## D019 · 2026-12-03 02:16–02:17 ET · Sean Brennan
The demo's "Package installs from GitHub URLs" section looks up the newest release with `fcn_DebugTools_findLatestGitHubRelease` instead of hard-coding one. Sean, 02:16: "It would be poor practice to hard-code something in here only to have it break again if there's an online change ... the point of the demo code is to demonstrate good practice." 02:17: "Yes, write it". Supersedes Claude's 02:13 proposal to hard-code `DebugTools_2026_09_25`.
Affects: script_demo_DebugTools.m (W002); the test script (W004).

## D020 · 2026-12-03 02:32–02:34 ET · Sean Brennan
T001 passed (02:32): "The script_demo runs end-to-end now. It's still slow, and requires user entry, but no need to test it further now." "Q019: Yes": commit the migration. "Q020: Yes": read by Claude as the recommended A: W006 builds one list that drives both the fcn_DebugTools_menuManageSelections menu and a no-prompt run of chosen or all demos. ← Q019, Q020
Affects: branch claude/2026-12-03-DebugTools-template-v1.2 (commit); W006.

## D021 · 2026-12-03 02:40–02:41 ET · Sean Brennan
Git mode changed from branch mode to owner commits. 02:40: "Please make it a project rule to provide copy/paste box each time a commit needs to occur. Sean handles Git operations (see rules). Were rules vague?" 02:41: "Q021: A". Claude posts every commit message in a code block; Sean does every git operation that changes something. Claude's commit 6cac2a0 and push of claude/2026-12-03-DebugTools-template-v1.2 (02:35–02:36, under the old branch-mode line) stand; Sean merges or closes that pull request. ← Q021: A
Why: Sean handles git; the rules as written said otherwise (kit review points in the 02:40 message).
Affects: CLAUDE.md (Git), .claude/settings.json (owner-commits deny rules, branch-mode allows removed), .claude/settings.local.json (git add/commit allows removed).

## D022 · 2026-12-03 02:51–02:55 ET · Sean Brennan
Tonight's release: the migration merge, W007 (the installer's internet detection), W004 and W003. 02:51: "create a release, quickly, solving the issue with the internet detection, and polish up, quickly, items that are obvious errors ... This repos release is holding up other repos right now." 02:55: "Q022: (A)". W005, W006, W001 and Goals 2–4 wait for later releases. ← Q022: A
Affects: Functions/fcn_DebugTools_autoInstallRepos.m, Functions/script_test_fcn_DebugTools_installDependencies.m, script_demo_DebugTools.m; VDCore (W072) and the repos waiting on this release.

## D023 · 2026-12-03 15:33 ET · Sean Brennan
Release notes for DebugTools_2026_12_03: the demo's in-progress entry is cut into README.md "Major release versions" (reader-facing, shorter), one line left in the demo, and the same text used for the GitHub release (Q028: A). Credit: "Q028 (A) Feel free to take credit for the work. You did all the heavy lifting!" So the release notes and the demo line name Claude (Anthropic's AI assistant) as main author, with Sean Brennan testing. Revision entries inside the functions keep their "by Sean Brennan (drafted with Claude)" form. ← Q028: A
Affects: README.md, script_demo_DebugTools.m, the GitHub release text.

## D024 · 2026-12-03 22:40 ET · Sean Brennan
W010's rate-limit guard: the threshold (20) is an EDIT HERE value ("I like 1.4, yes."), and below it the installer does NOT go to GitHub, even when nothing is installed yet, unless a force flag is set: "it should be flag-gated and default to NOT try if near the rate limit ... Grabbing downloads when the limit is below 20 should require flag-forcing, which implies someone using the tool who really (really) knows what they are doing and the consequences." Why (Sean's case from this semester): a student's accidentally edited installer downloaded over and over, tripping the limit almost every time, "but never doing anything"; once the easy fix was found, "there was still no way for her to download the repos easily because the limit had been tripped." Replaces Claude's 22:35 default (warn and try anyway when nothing is installed).
Affects: W010; Functions/fcn_DebugTools_autoInstallRepos.m (and every repo's Installer/ copy after the next release).

## D025 · 2026-12-03 22:51 ET · Sean Brennan
W010 details. The stop message names the cool-down: "strongly agree that we should mention the cool-down time. As well, it tells the student the what/when/why: what happened, when they can come back, and that it's not their fault." A force lasts one run only: "Yes, one run only is a good way to handle this." (Q030: A; the installer clears the force flag as it reads it.) Refusing at 19 when a small install might fit is accepted: "it just doesn't work well in the classroom setting." Order: W005 first, then W010: "If we can fix this, it actually creates a deeper guard layer against the issues W010 are trying to solve." Noted, not a task: Sean has thought of shipping the installer as p-code so students cannot edit it by accident. ← Q030: A
Affects: W005, W010; Functions/fcn_DebugTools_autoInstallRepos.m.

## D026 · 2026-12-04 00:51 ET · Sean Brennan
W010: when offline or under the rate-limit threshold, the installer finds each repo's installed release by a marker file the installer writes into every `Utilities\<tag>` folder, holding the repo URL ("Q034 (A)"; "2.2 is indeed an issue"). When the rate-limit query itself fails while online, the install continues with a note ("Q031 (A)"). Sean raised with it a bigger, separate problem: dependencies of dependencies are not tracked ("we're not keeping track of dependencies within dependencies within dependencies"), so a library can fail later calling another library that was never installed; "the right way to do it should not be to go to the internet, but to have the repo itself very clearly specify and expose the repos it needs to function", with a complete list per repo so the search depth is 2. Taken out as W012 (Q035). ← Q034: A, Q031: A
Affects: W010, W012, B003; Functions/fcn_DebugTools_autoInstallRepos.m.

## D027 · 2026-12-04 00:54 ET · Sean Brennan
W012 design: each repo lists only its direct dependencies, shipped with its releases; the installer reads the list from each installed folder and recurses locally; the release check compares the list with the code's calls (Claude's Q035 option A). Sean: "Yes, with the latest fix, recursion is now completely cheap. That wasn't the case even an hour ago, which is why this is a perfect time to bring this up." Then, 00:54: "Q035 (A)". ← Q035: A
Affects: W012, W009 (Templates bootstrap), every IVSG repo's settings.

## D028 · 2026-12-04 02:31 ET · Sean Brennan
`Classes/` stays off the demo's path: "W003 (no) Classes is a tutorial on how to use classes in MATLAB. The tutorial focused on debugging toolsets, which is why it is sitting there. Unsure of where to put it and how to tag it in terms of rules." Where it lives and how the rules treat teaching material: Q037. 02:32: "Q037 (A)": it stays in `Classes/`, labelled as teaching material in CLAUDE.md (Layout) and README.md (directories); a kit-wide rule for teaching-material folders goes to the weekly kit review. ← W003, Q037: A
Affects: script_demo_DebugTools.m (unchanged), CLAUDE.md (Layout), Q037.

## D029 · 2026-12-04 11:29 ET · Sean Brennan
Owner-commits mode stays (D021). Sean asked at 11:25: "Can I give you a one-time approval to Handle the git commit? I'll do the review on the merge step". Claude answered that the deny rules in `.claude/settings.json` block `git commit`/`git push` whatever the chat says, and that Claude does not loosen its own permission rules. Sean, 11:29: "Question 040, A": Claude prepares each commit (files, message, what to tick) and Sean commits in GitHub Desktop. ← Q040: A
Affects: nothing changed; CLAUDE.md (Git) and the deny rules stand.

## D030 · 2026-12-04 19:08 ET · Sean Brennan
W012, offline with libraries missing. Sean asked at 19:06: "In 1.2, what to do if offline, and on a computer that does not have other repos downloaded?" Claude answered that nothing can be installed then, and proposed a clearer stop. Sean, 19:08: "Q044(A)": offline, the installer checks the whole dependency list first and adds nothing to the path until all of it is found. If any repo is missing, it ends with one error that lists every missing repo and which repo needs it, and gives both ways out: connect and run again, or copy a whole `Utilities` folder from a computer that has run the demo (the `installedFrom.txt` markers travel with it). ← Q044: A
Affects: W012 plan 2.3 and test 5.2.4; fcn_DebugTools_autoInstallRepos (when W012 is built).

## D031 · 2026-12-04 19:09 ET · Sean Brennan
W012 file format. Sean, 19:09: "Q042 (A)": each repo lists its direct dependencies in `dependencies.json` at its root (an array of {"Name","URL","Subfolders"}, optional "Prefix"; `[]` when there are none), read with MATLAB's built-in `jsondecode`. ← Q042: A
Affects: W012 plan 3; new fcn_DebugTools_readDependencyList; every repo (by change request).

## D032 · 2026-12-04 19:09 ET · Sean Brennan
W012, where a repo's own list lives. Sean, 19:09: "Q043 (A)": only in `dependencies.json`. Bootstrap v1.3 reads it into `repoSettings`, and the demo's EDIT HERE dependency lines (and `DependencySubdependencyRootNames`) are removed, so the list exists in one place. ← Q043: A
Affects: W012 plan 4.2.2; Templates change request (bootstrap v1.3, with W009 and W013).

## D033 · 2026-12-04 21:43 ET · Sean Brennan
Overnight work and one larger release. Sean, 21:42: "You can continue if you'd like ... Feel free to stage and fix W items. I'd really like DebugTools to be issue-free, as much of the work in the coming days is to bring other repos into the new DebugTools usage." 21:43: "For staging, I'm fine to make a "large" release that mixes topics as needed. The remaining fixes, to my knowledge, aren't as foundational as the ones we just did." So: Claude fixes W/B items unattended, each staged and tested outside the repo (`Project_DebugTools\staged\<item>\`, with fingerprints); they go into the W012 branch together, as one release with W012, when Sean says so (L007: one hand on the folder at a time).
Affects: work queue; the W012 release (Q047).

## D034 · 2026-12-05 10:48 ET · Sean Brennan
Release name and go-ahead (Q047: B; Q048: A). Sean, 10:48: "Let's get the changes you made into commits, and it looks like from your suggestions, into a merge and release. Agree? (release name: DebugTools_2026_12_05)". So: the W012 release plus the overnight fixes (B004, B005, W014, W015) go out as DebugTools_2026_12_05; Claude copied the staged fixes into the W012 branch at 10:5x after the fingerprint check.
Affects: thisInstallerRelease, README release notes, demo history; W012, W014, W015, B004, B005.

## D035 · 2026-12-05 13:21 ET · Sean Brennan
"Q049 (A)": the records of release DebugTools_2026_12_05 (items done, T004 passed) go on the next job's branch, `claude/2026-12-05-DebugTools-W016-cleanPath-in-demo`, not a branch of their own. ← Q049: A
Affects: work_queue.md, handoff.md.

## D036 · 2026-12-05 13:21 ET · Sean Brennan
"Q050 (A). Agree, and good explanation on your thinking - very helpful." DebugTools' demo setup calls `fcn_DebugTools_cleanPath` right after putting its own folders on the path, as other repos are asked to (W016). D014 kept the bootstrap's install code out of DebugTools; it did not decide against cleaning the path. `cleanPath` keeps its present scope (library copies and folders that could hide a repo function); other repos' plain folders stay on the path. Raised by Sean, 13:18, after `path` showed many other repos' folders while testing T004. ← Q050: A
Affects: script_demo_DebugTools.m; the Templates bootstrap v1.3 request (W009, W013).

## D037 · 2026-12-05 13:57 ET · Sean Brennan
"Q051 (A)": Claude writes the second Templates change request, `Templates/Documents/Claude/requests/from_DebugTools_2026-12-05.md`, as drafted at 13:56: (1) W009, find the newest installed DebugTools by the date in its folder name; (2) W012 plan 4.2, the repo's dependency list lives only in `dependencies.json`, read by the bootstrap with `jsondecode`, and the EDIT HERE dependency lines go; (3) the bootstrap's own offline branch is removed and the installer handles offline. A one-line pointer to it was added to the 12-04 request. ← Q051: A
Affects: W009, W012 (plan 4.2), W013; Templates bootstrap v1.3.

## D038 · 2026-12-05 22:11 ET · Sean Brennan
"Q054 (A)": `FieldDataCollection_VisualizingFieldData_PlotWorkZone` is the real work-zone plotting repo (both its demo and PlotWZ's demo name it). Dependency lists name PlotWorkZone; PlotTire's demo, which installs `..._PlotWZ`, should install PlotWorkZone instead (part of PlotTire's future change request). The local `PlotWZ` folder, holding the same 27 `fcn_PlotWZ_` files, is left alone; what to do with it is Sean's call. Found by the 21:2x rescan (W012 plan 4.3). ← Q054: A
Affects: W012 (dependency proposal), PlotTire, 3DVehiclePlotting, SafetyMetricsClass.

## D039 · 2026-12-05 23:09 ET · Sean Brennan
"Q056 (B). They are rare though, and usually only for debugging until code can be pushed into IVSG": student repos live under the students' own GitHub accounts, are rare, and are temporary. ← Q056: B
Affects: W012 (installer warnings for repos outside ivsg-psu).

## D040 · 2026-12-05 23:09 ET · Sean Brennan
"Q057 (A) This should be kept local, especially as it's computer dependent." A function index of IVSG repos (names, function names, owners, copies) stays on Sean's computer; it is never published. A few IVSG repos are not cloned locally (in use, or with file names GitHub cannot download). Also: "we only list public repos ... as dependencies now anyway. The use of ONLY public repos for includes is already a general rule in IVSG"; a scan should flag a private dependency called from a public repo. And: "we fix what we can fix, and ignore what we cannot": the dependency fix applies to repos whose installer is new enough; others fail as they would now. ← Q057: A
Affects: W012 (scope; the scan becomes a kept, local tool).

## D041 · 2026-12-05 23:30 ET · Sean Brennan
"Yes, I totally agree with 1.3. Nothing persists off-computer that would invite privacy issues. Yes, I'd need to build another repo, add the kit, add the agent. That's fine if it's just one": the crawler lives in a new private repo, not in DebugTools; its output (index, findings) is git-ignored and never committed. The dependencies.json reader and the installer's messages stay in DebugTools, the one home of the file format. ← Q058: A
Affects: W012; the new repo (D042).

## D042 · 2026-12-05 23:30 ET · Sean Brennan
"RepoCensus works great for me. Our teams work involves a LOT of mapping and vehicle work, so the word "Atlas" gets too confused with mapping. And Census is something that happens periodically, but is very important." The new repo is named RepoCensus (functions `fcn_RepoCensus_...`). ← Q059: B
Affects: the new repo; W012.

## D043 · 2026-12-05 23:47 ET · Sean Brennan
"Q060 (A)": when an installed library has no dependencies.json, the installer says so only when `MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG` is on (Sean sees it, students do not); it may be made louder once most libraries have files. ← Q060: A
Affects: W012 part 2 (case C13), fcn_DebugTools_autoInstallRepos.

## D044 · 2026-12-05 23:47 ET · Sean Brennan
"Q061 (A)": dependencies.json has no version number and stays a plain list. Rule for every later change: unknown fields are ignored, and a field never changes its meaning, so old installers read new files safely. ← Q061: A
Affects: W012 part 2 (case C14), fcn_DebugTools_readDependencyList, the README spec RepoCensus is built to.

## D045 · 2026-12-05 23:52 ET · Sean Brennan
"Going with (A) on Q062": the W016 branch (W016 and the records of 2026-12-05) went into `main` before W017 started, so W017's branch starts from `main`. Squashed and merged 23:54 as c5a1e0b (PR #12); W017 branch `claude/2026-12-06-DebugTools-W017-format-cases` made by Sean 23:56. The W016 branch was deleted both locally and on GitHub ("Q063: (A) This is what I did", 23:57). ← Q062: A, Q063: A
Affects: W016 (in main, not yet released), W017.

## D046 · 2026-12-06 01:43 ET · Sean Brennan
"Please do W001, then W006. Both can be done immediately." W001 (README sections for every function) and W006 (the demo as a menu, design A of D020) are done now, in that order, while Sean sets up RepoCensus and Templates with the new kit (~15 min away). With no branch ready, Claude stages both in `Project_DebugTools\W001\staged\` and `W006\staged\` (D033 pattern; L007), to be copied into a branch Sean makes. Also: "Q032: close this question, it's been cleaned up." ← Q032
Affects: W001, W006, README.md, script_demo_DebugTools.m, .gitignore.

## D047 · 2026-12-06 02:12 ET · Sean Brennan
"Q064 (A)": keeping DebugTools' CLAUDE.md, .claude folder and Claude records out of its releases becomes a W-item (W021), plan only first. Same message: branch `claude/2026-12-06-DebugTools-W001-W006-readme-demo-menu` for W001 + W006 (Claude's suggested name), "wrap up W001 and W006, I'll test quickly and read over quickly". ← Q064: A
Affects: W021, W001, W006.

## D048 · 2026-12-06 02:26–02:28 ET · Sean Brennan
After T005 ("passed all tests except 31 (crashes out)", 02:24; the crash is B007): "That's a hard one to test, because it's a time-consuming one. We might not include it on the list if its run time is long." (02:26) and "There's some functions in the README that aren't in the demo. Let's try to have all the functions in the library exposed in the demo." (02:28). Done in the same branch: W020, a demo for every function (52 menu entries); the release-check demo now runs the check on a tiny made-up repo (seconds, in "run all"), and the full DebugTools check is left out of the menu (README gives the command). That last part is Claude's default, open as Q065.
Affects: W020, B007, script_demo_DebugTools.m, Q065.

## D049 · 2026-12-06 15:05 ET · Sean Brennan
"Before I do a commit, see: C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\from_Templates_2026-12-06_c.md. We'll do Q065 (A) option first, then T005b, then above request - all impact the menu and make sense on this current commit." So: the release-check demo stays as built (tiny made-up repo, in "run all"; the full check only from the README command); Templates' request C (menu `s` key; scripted answers for tests) becomes W022 and goes into the same uncommitted branch, after T005b. ← Q065: A
Affects: W020, W022, script_demo_DebugTools.m, fcn_DebugTools_menuManageSelections.

## D050 · 2026-12-06 15:11 ET · Sean Brennan
"Q066 (A)": the menu's caller marks lines with two optional fields, `IsSubmit` and `IsDefaultWhenDone` (no field: the old `s` behavior), and a test gives scripted answers in the environment variable `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES` (separated by `|`, shared by nested menus). The function's inputs and outputs are unchanged, so no caller changes. ← Q066: A
Affects: W022, fcn_DebugTools_menuManageSelections, its test, script_demo_DebugTools.m, README.

## D051 · 2026-12-06 15:25 ET · Sean Brennan
"Q067 (A). Doing this now.": the branch `claude/2026-12-06-DebugTools-W001-W006-readme-demo-menu` (commit 697f54e, W001, W006, W020, W022, B007) goes into main by Squash and merge, as #12 and #13 did, with the full commit message pasted into the squash dialog. Done 15:25: main 1ab4b42 (PR #14); Claude checked 15:28 that its files equal 697f54e's (`git diff --stat 697f54e 1ab4b42`: no difference). ← Q067: A
Affects: W001, W006, W020, W022, B007.

## D052 · 2026-12-06 15:26 ET · Sean Brennan
"Q068: A, release now": release DebugTools_2026_12_06 with W016, W017, W001, W006, W020, W022, B007. Claude prepares it (installer release name, README release notes, demo history to one line, installer test hidden) on a new branch Sean makes (`claude/2026-12-06-DebugTools-release-2026_12_06`, from main 1ab4b42, 15:28); Sean commits, merges and creates the release. ← Q068: A
Affects: fcn_DebugTools_autoInstallRepos, README, script_demo_DebugTools.m.

## D053 · 2026-12-07 2:12–2:14 PM ET · Sean Brennan
W023 design. "Q071 (A)": a question break is one optional field, `BreakBefore`, on the question it comes before: `true` = a blank gap; text or a cell array of lines = instructions, printed in the order given. "Q072 should have been (A) (typo)" (2:13 PM, correcting his 2:12 PM "Q072 (B)"): each break carries its own `BreakWrap`, 'question' (default) or 'full'. Header lines: `MenuHeader` on `selections(1)` (Claude's design, not objected to). Mock-up approved 2:14 PM: "Yes, build it". Breaks and headers are not menu lines, so answers{k} stays tied to selections(k). ← Q071: A, Q072: A
Affects: W023, fcn_DebugTools_menuManageSelections, its test, script_demo_DebugTools.m, README.

## D054 · 2026-12-07 2:30–2:33 PM ET · Sean Brennan
Release with W023 soon, as other repos need it (2:29 PM: "Planning a merge, then release, of latest version as other repos need this"). Q073 (one branch, two commits: W023, then release prep; one release) taken as A from Sean's 2:30 PM "Will do the merge. Please suggest a branch name in prep for pre-release clean-up"; Claude said so at 2:30 PM. Records branch squash-merged as ba86a3c (PR #16; same files as 8d066d4, checked); branch `claude/2026-12-07-DebugTools-W023-menu-breaks-and-release` made from main by Sean (2:33 PM). ← Q073: A
Affects: W023, the next release (name not yet given; default DebugTools_2026_12_07).

## D055 · 2026-12-07 3:12 PM ET · Sean Brennan
B009 fix, after Sean rejected the desktop skip (L012). "Q074 (A) - it's a good idea, even if it does require a bit of rebuild in the code": the menu builds each screen as plain text lines with a color per piece, then prints them; a new optional third output `screens` returns every screen shown, and the tests check it the same way in the desktop and under -batch, with no skips; colors are a person's check. "Q075 (A) - nothing is pressing on this now. The need for the menu is for later this evening.": the release waits for this fix. ← Q074: A, Q075: A
Affects: fcn_DebugTools_menuManageSelections (outputs: answers, timelog, screens), its test, README; B008 in the menu; the release.
Built 3:20 PM (Claude), with one change from Q074's text, Claude's call, reported to Sean: the check "under -batch, the console text equals `screens`" is NOT in the test script, because a check that runs only under -batch would make the test differ between the desktop and -batch, which is what L012 objects to. It is done instead by Claude's hidden runner `Project_DebugTools\scratch\claudeRun_compareW023.m` (printed bytes of 5 old menus equal the released function's; both W023 layouts equal the T006 mock-ups).

## D056 · 2026-12-07 3:46 PM ET · Sean Brennan
Commit 1 (W023, B009) pushed as c41da09 on `claude/2026-12-07-DebugTools-W023-menu-breaks-and-release`; release prep goes ahead on the same branch with the release name DebugTools_2026_12_07. Sean, 3:46 PM, answering Claude's 3:45 PM question ("Has commit 1 been pushed, and is the release name `DebugTools_2026_12_07`?"): "Commit is pushed. Proceed." Claude took "Proceed" as yes to the default name.
Affects: `thisInstallerRelease` in fcn_DebugTools_autoInstallRepos, README release notes, the demo's history line, the release tag.

## D057 · 2026-12-07 4:08 PM ET · Sean Brennan
What comes after release DebugTools_2026_12_07, answering Q076 (which item next) with both. Sean, 4:08 PM: "W013 and W009 might be closed now... Can you check? Step 1: Item 1.2 is easy, so let's just do that now also. Please add 2.1, 2.2, and 2.3 to "do now" list. Those are very easy fixes. W019 is also easy, let's get that off the to-do list in this batch. ... Step 2: I agree, W021 is quite important. Please plan that one out, think about different approaches and the pros/cons of each, and share ideas when ready. ... Step 3: RepoCensus agent is now up, if you want to add that. I'm waiting on repo-to-repo handoffs as the Kit agent is now working on a standard way to do this, as a skill." In the 3:57 PM list, 1.2 was the release records, 2.1 the cprintf test's desktop skip (now W024), 2.2 B008 in the table printer, 2.3 B006. Claude added to the same batch the `scriclear` fix (L013) and B010 (found while working in time2String). Branch `claude/2026-12-07-DebugTools-batch-fixes-and-records`, made by Sean from main 71269d9 at 5:16 PM. ← Q076: A and B, Q077, Q079
Affects: W013, W009 (confirmed done), W019, W024, B006, B008, B010, L013, W021 (plan: Q078), W018 (waits on the Kit's handoff skill).

## D058 · 2026-12-07 10:52 PM ET · Sean Brennan
W021 goes ahead with approach A: a committed `.gitattributes` marking `/CLAUDE.md`, `/.claude` and `/Documents/Claude` `export-ignore`, so release zips leave Claude's files out; checked on the next release's tag zip; plus a kit note (the same file for every library repo; `claudeMdExcludes` for user repos). B (the installer deleting those folders in user repos) is dropped. Copies already installed in other repos go to RepoCensus as a search item, held until the mailbox is ready. Sean, 10:52 PM: "Q078 (A), Option (B) seems risky, especially one Utility reaching into others and doing deletions. Not good practice. Suggest instead posting a feature request to the RepoCensus to tag this as a search item for all repos, and fix it at once. Hold on this request because a "mailbox" system is being built now to pass these requests seamlessly." Branch `claude/2026-12-07-DebugTools-W021-export-ignore`, made by Sean from main 6b255e0 at 10:56 PM. ← Q078
Affects: W021, W018 (the held request), `.gitattributes`, CLAUDE.md Layout, the demo's release-in-progress entry; plan `Project_DebugTools\W021\plan_W021.md`.

## D059 · 2026-12-07 11:17–11:18 PM ET · Sean Brennan
Release next: everything in main since DebugTools_2026_12_07 (W021, and the evening batch: W024, B008, B006, W019, B010, the `scriclear` fix), as DebugTools_2026_12_07b. Claude's 11:16 PM question Q080 (A: branch `claude/2026-12-07-DebugTools-release-prep`, release name `DebugTools_2026_12_07b`; B: records only, release later). Sean, 11:17 PM: "Branch claude/2026-12-07-DebugTools-release-prep created"; 11:18 PM: "Q080 (A)". The release name is Claude's default inside option A; if the release is made after midnight, Sean may prefer DebugTools_2026_12_08 (one line in the installer, the README heading and the demo line). ← Q080
Affects: `thisInstallerRelease` in fcn_DebugTools_autoInstallRepos, README release notes, the demo's history line, the release tag; W021's zip check (plan 4.3).

## D060 · 2026-12-07 11:30 PM ET · Sean Brennan
The records for release DebugTools_2026_12_07b go in on a branch of their own, now, rather than waiting for the next piece of work. Asked as a click-box (Q081): "Records branch now (Recommended)" chosen. Branch `claude/2026-12-07-DebugTools-records-after-07b`, made by Sean from main 24c4a2d at 11:32 PM. ← Q081
Affects: work_queue.md, decisions.md, handoff.md.

## D061 · 2026-12-07 11:39–11:4x PM ET · Sean Brennan
Next item, and how to fix it. Q069 and Q070 wait for the kit's commit-message skill (Sean, 11:37 PM: "This item is also being added to the core Claude rules as a skill. It's about to be released, and once it is, we should circle back and essentially functionalize this process in a form that human users would also follow. So this is also a set of items that should wait for the kit update."). Of the items that do not wait on the kit, Sean chose the fileTouch spaces bug (Q082, click-box: "fileTouch spaces bug (Recommended)"), and, once it was reproduced, the smallest fix (Q083, click-box: "Quote the path (Recommended)") over removing the system call (Java setLastModified, which would change what cmdout holds). Branch `claude/2026-12-07-DebugTools-B011-fileTouch-spaces`, made by Sean from main 0b4718d at 11:58 PM. ← Q082, Q083
Affects: B011, fcn_DebugTools_fileTouch and its test script, Q069, Q070.

## D062 · 2026-12-08 12:09–12:26 AM ET · Sean Brennan
Overnight work, without Sean, on the items that do not wait for the kit or the mailbox, and the decisions it needed (all click-boxes). Q084 (which items): "Style survey (Goal 3)", "Demo TO-DOs check", "Prep for decisions". Sean, 12:13 AM: "is Claude able to accept Sean's answers to the open questions items while working? (2.1, 2.2, 2.3, 3.1) Most seem easy and if we can answer these, they clear out nearly all to-do items in DebugTools through an overnight run." Then: Q085: "Same setting as menu (Recommended)" (W025: scripted answers for the five input() functions from MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES); Q086: "Error, if no caller breaks (Recommended)" (B012: extractPlotFormat's leftover check; a warning instead if an IVSG caller would break); Q087: "Also code a pilot" (W026: Goal 4 plan, caller lists and one or two both-form functions, staged); Q088: "DebugTools_YYYY_MM_DD (Recommended)" (the release-tag rule from now on, a letter suffix for a second release the same day); Q089 (where the overnight work waits): Sean, 12:26 AM, "Please do", to Claude asking for a branch to write into overnight (not made before Sean paused the run at 2:18 AM: "Need to pause here. Please prepare a handoff and commit. Session will need to restart."). ← Q084, Q085, Q086, Q087, Q088, Q089
Affects: W025, W026, W027, B012, B013, CLAUDE.md (tag rule), the demo's TO-DO list.

## D063 · 2026-12-08 2:51–3:09 AM ET · Sean Brennan
After the restart, with branch mode back (Sean's kit update, kit Q212 A, merged as e3d9210 by Sean, 3:09 AM: "Merge complete."). All click-boxes. Q090: "A: Update both lines" (CLAUDE.md's Git "In plain words" line now says branch mode; Related repos now names the shared requests mailbox). Q091: "B: Take it, after B012" (Kit request W037, a new fcn_DebugTools_checkPrivateFolder: W028, after B012 and W025). Q092, Sean's own answer: "Before answering: open .claude\settings.local.json directly with Read (a search can skip git-ignored files) and look for //C:/ rules. None there: A (Done). Some there: write the replacement lines to scratch for Sean, as the request says." (4 were there: W029, L014). Q093: "A: Sean merges first" (Claude's branch starts from origin/main after Sean's kit update is merged). Sean, 3:09 AM: "Yes, after merge" (start the records branch then). ← Q090, Q091, Q092, Q093
Affects: CLAUDE.md (Git, Related repos), W028, W029, L014.

## D064 · 2026-12-08 3:48 AM ET · Sean Brennan
Q094 (click-box): "A: Send it now". DebugTools asks the Kit to settle its W010 (used commit-message files: moved to `pushed\` or left in place), with this repo's L003/L011 as input, and whether human users follow the same practice; Q069/Q070 wait on the answer. Sent as REQ_DebugTools_W030. Also 3:48 AM: "Merged" (the restart records, 9cba942, PR #25). ← Q094
Affects: W030, Q069, Q070.

## D065 · 2026-12-08 ~4:0x AM ET · Sean Brennan
Before leaving for the night, Sean, 4:01 AM: "Are there any offline tasks that you're able to queue up and crank through while I'm away?" Q095 (click-box, all four picked): "B012 + B013 bugs, W025 scripted input(), W028 checkPrivateFolder, W026 pilot, staged only". Q096: "A: One branch, one PR": everything on `claude/2026-12-08-DebugTools-B012-B013-bugs`, one commit per item, pushed as each passes its tests, ONE merge request waiting for Sean in the morning (L015). ← Q095, Q096
Affects: B012, B013, W025, W028, W026.

## D066 · 2026-12-08 (answered by 11:19 AM ET) · Sean Brennan
The gradeAnswers test data is not student data; it is a field-naming problem. Sean: "The names are referential names given to the problems (used in the help function - a helper. These have no relation to anyone's name. This is not a student data content problem, it is a bad field naming problem." Name = "the name of the problem in the menu, used as a tag. Rename to ProblemTagString? (a bit clunky)"; studentNumberString = "a semi-random number assigned to a student at the start of the semester, no meaning outside this course. Not student identifying."; answers = "local variable that records student answers for this particular quiz. Not the correct answers". The two psu.edu addresses are both Sean's ("The second is an alias for the first"): "Perhaps this needs to be a change-request to the Kit to note this, to avoid flagging all Sean's codes as violations of identifying information!" "But the above issues are field renaming problems, which should be fixed to avoid future issues. And DebugTools is the right place to do this." ← Q097
Affects: W025 (gradeAnswers part unblocked; the data stays), W031 (field renaming, plan first: an interface change), W032 (Kit request).

## D067 · 2026-12-08 (answered by 11:19 AM ET) · Sean Brennan
On the W026 pilot: "Test cases for input variations MUST exist in script_test_fcn_DebugTools_number2string.m. Please check for similar issues in other functions as well." Clarified 11:19 AM: "Sean is asking for explicit testing of name-value pair formats, not just positional inputs." Recorded as rule L016. Copy-in of the pilot not yet decided. ← Q098, Q100 (not answered; superseded by the 11:19 message)
Affects: W026, W033, L016.

## D068 · 2026-12-08 (answered by 11:19 AM ET) · Sean Brennan
"A: Release now": DebugTools_2026_12_08 from main 1c77065 (B012, B013, B014, W025 four of five, W028, B011). ← Q099
Affects: W025, W028; branch `claude/2026-12-08-DebugTools-release`.

## D069 · 2026-12-08 ~11:5x AM ET · Sean Brennan
DEMO cases must be simple, copy-pasteable calls (L018, Sean 11:51 AM). Q101 "A: Before this merge": all 7 Claude-written DEMOs the audit found (getTypedInput, checkPrivateFolder, menuManageSelections, replaceStringInDirectory, readDependencyList, confirmTimeToProcessDirectory, queryNumberRange) and the main demo's getTypedInput entry are fixed on the release branch before the merge. Sean, 11:54 AM: "Sean is trying to get the changes ready for release, so intentionally seeking out and fixing issues now with last night's work." ← Q101
Affects: W034, the release DebugTools_2026_12_08.

## D070 · 2026-12-08 (answered by 12:41 PM ET) · Sean Brennan
"A: Both forms, now": before the release, fcn_DebugTools_getTypedInput accepts both its old positional inputs (callerName, fid) and CallerName=... / FID=... (KIT-D031), with explicit Name=Value test sections (L016); its DebugTools callers switched to Name=Value. Sean, 12:41 PM: "No release yet. So no harm. Let's go ahead and get the release ready. Round 2!" ← Q102
Affects: the release DebugTools_2026_12_08.

## D071 · 2026-12-08 12:42 PM ET · Sean Brennan
"We might as well put the other name value fixes into this release as well. It's not complete, but does move in the direction and gives exemplars that students can see in writing their codes." Done on the release branch: the W026 pilot (number2string, addStringToEnd as both-form functions) copied in; W033's 'Name',value and any-case test sections for the five functions that already had options. Claude also put VDCore's request W084 (monitorInternetConnection option ShowCtrlCHint, default unchanged) into this release as W037, as a Name=Value change; Sean may drop it before the merge.
Affects: W026, W033, W037, the release DebugTools_2026_12_08.

## D072 · 2026-12-08 1:29 PM ET · Sean Brennan
W026 order: A (the 15 functions never called outside DebugTools), then B (the lightly used ones), and C: start one heavy function now, Sean's note: "checkInputsToFunctions" (plan first, its own release). ← Q103: A, B, C
Affects: W026.

## D073 · 2026-12-08 1:29 PM ET · Sean Brennan
W027 style fixes for the next batch: (a) `end % Ends fcn_INTERNAL_…` comments, (b) repeated figure numbers in 6 tests, (c) ~20 test scripts into the DEMO/TEST/FAST/BUG layout, (e) the `% IVSG template:` lines. (d) Code Analyzer messages, Sean's note: "Let's put this as a Someday item. Good idea but takes a long time." (W039) ← Q104: A, B, C, E
Affects: W027, W039.

## D074 · 2026-12-08 1:29 PM ET · Sean Brennan
Send the RepoCensus starting brief (W018) and the request to find Claude's files in installed Utilities copies (W021) to the RepoCensus mailbox now. ← Q105: A
Affects: W018, W021.

## D075 · 2026-12-08 1:29 PM ET · Sean Brennan
W031: plan all three renames (`Name` → ProblemTagString, plus Claude's names for `studentNumberString` and `answers`), both old and new names accepted during the change; Sean agrees the plan. Sean's note: "Like the idea to softly push the change out. The primary repo using this tool is VDCode. Suggest posting an issue with that repo to suggest style changing to new format, once the field renaming is completed and merged." ("VDCode" read as VDCore: the usage file shows VDCore with 59 gradeAnswers calls, and Classes/Grading/CollectStudentSubmissions with 4.) ← Q106: A
Affects: W031, W040.

## D076 · 2026-12-08 1:29 PM ET · Sean Brennan
The next release holds W025's gradeAnswers part plus the low-risk picks (D072 A and B, D073), in one merge request when all are tested, and W031 too once Sean has agreed its plan. checkInputsToFunctions (D072 C) gets a release of its own. ← Q107: A, B
Affects: W025, W026, W027, W031.

## D077 · 2026-12-08 (answered by 1:3x PM ET) · Sean Brennan
W040: once W031 is merged, the request to VDCore to move to the new gradeAnswers names goes as a mailbox request (KIT-D052), not as a GitHub issue. ← Q108: A
Affects: W040.

## D078 · 2026-12-08 (answered by 1:4x PM ET) · Sean Brennan
W031: rename in DebugTools' own examples (tests, demo, README) `Name` → `ProblemTagString` and `studentNumberString` → `submissionCodeString`; the code strings menuManageSelections runs with eval also see `responses`, the same value as `answers`, which keeps working. Basis: the VDCore scan (hidden, read only, private folders skipped) showed neither DebugTools function reads `Name` or `studentNumberString`; `answers` is part of the interface. Plan `Project_DebugTools\W031\plan_W031.md`. ← Q110: A (Q109 withdrawn: Sean asked for the scan first)
Affects: W031, W040.

## D079 · 2026-12-08 1:4x PM ET · Sean Brennan
Priorities list format: in the work-queue file, `[x] QUEUED` or `[ ] NEXT QUEUE | BLOCKED | HELD | SOMEDAY`, with a legend under it (rule L025, Sean's words there). ← Q111 (Sean's own answer, not a listed option)
Affects: the work queue's Priorities section.

## D080 · 2026-12-08 2:08 PM ET · Sean Brennan
W026 group B is all 21 functions of plan section 8 (`Project_DebugTools\W026\plan_W026.md`): B1, the 12 with at most 15 calls from other repos, then B2, the 9 with 16 to 51, all in this release. Left out: gradeAnswers (changed by W025 and W031 in this batch), testRepoForRelease, and the heavy, text-in-optional-slot, installer and already-Name=Value functions. ← Q112: A ("A: all 21, B1 then B2")
Affects: W026.

## D081 · 2026-12-08 2:4x PM ET · Sean Brennan
B017 stays as it is for now: with FID=-1, printNumeredDirectoryList, printDirectoryListing and debugPrintTableToNCharacters still print to the console, as their headers now say; decide later (e.g. with W026 C). ← Q113: A ("A: leave as is")
Why: no outside caller sees a change in this release.
Affects: B017.

## D082 · 2026-12-08 2:4x PM ET · Sean Brennan
`fcn_DebugTools_hashStrings` with flagOutputs = -1 is fast mode: it skips the checks and scrambles as 0 does; the leftover debugging assert that made -1 always error is removed. ← Q114: A ("A: fast mode, like 0")
Why: -1 is the IVSG fast mode; none of the 48 outside calls passes -1, so none changes.
Affects: B018, `Functions/fcn_DebugTools_hashStrings.m` and its test (BUG 90001, FAST 80002).

## D083 · 2026-12-08 6:3x PM ET · Sean Brennan
checkInputsToFunctions' 3rd input gets two Name=Value names: `RequiredLength=` for a row count (N or [A B]) and `LikeStructure=` for the 'likestructure' template; giving both, or one input both ways, is an error. Positional calls unchanged. ← Q115: A ("A: Two names")
Affects: W026 C.

## D084 · 2026-12-08 6:3x PM ET · Sean Brennan
checkInputsToFunctions takes both forms through an `arguments` block, the pattern of the 31 functions already converted (KIT-D031), at about +5 µs a call. ← Q116: A ("A: arguments block")
Affects: W026 C.

## D085 · 2026-12-08 6:3x PM ET · Sean Brennan
W044 (the speed of checkInputsToFunctions, ~85 µs a call, likely its `dbstack` on every check) goes into the same release as W026 C. ← Q117: B ("B: In the same release")
Why (Claude's reading): one review of the most-used function; the speed-up more than pays back the arguments block's cost.
Affects: W026 C, W044, D072 (W026 C's release was to carry nothing else; now it carries W044 too).

## D086 · 2026-12-08 7:0x PM ET · Sean Brennan
checkInputsToFunctions' first two inputs (variable, variableTypeString) are required in the arguments block; the list of types comes from any call with an output, e.g. `fcn_DebugTools_checkInputsToFunctions([], '')`. The no-input call ends. ← Q118: A ("A: Required; list via ([], '')")
Why: the old-vs-new replay showed MATLAB reads text in an optional input as an option name when it matches the start of one: with optional first inputs, the type 'likestructure' became LikeStructure=... (45 outside calls would break), and a text variable such as 'F' could become FigNum=... Required inputs are always taken by position (probe `scratch\claudeRun_probeW026C_req.m`). Only DebugTools' own test called it with no inputs.
Affects: W026 C, D084 (kept, with this change), the test script, README, CLAUDE.md "Single sources".

## D087 · 2026-12-08 9:4x PM ET · Sean Brennan
W045 (type texts with typos in 13 outside calls to checkInputsToFunctions): DebugTools is unchanged; each repo holding such calls gets a mailbox request to fix its texts. Sean: "A, but check which repos do NOT yet have kits installed. Keep a list of those so Sean can prioritize these in the setup order." ← Q120: A
Found: VDClass (11 calls; has the kit) gets REQ_DebugTools_W045; ExtremaRoadEdge (1) and MapGenClassLibrary (1) have no kit, so they go on the list (W046). Proposed texts checked hidden: `scratch\claudeRun_checkW045Fixes.m`, 0 FAILED of 6.
Affects: W045, W046.

## D088 · 2026-12-10 10:30 PM ET · Sean Brennan
Do W047 now (the Kit's request: this repo's project code becomes DEBUG); W048 waits. Sean: "Yes, please do W047 now. Kit's bugging me. I'll nudge Kit about W030." ← Q121 (answered as B: only W047)
Affects: W047 (done), W048 (still Next queue), W030 (Sean nudges the Kit).

## D089 · 2026-12-10 11:29 PM ET · Sean Brennan
checkInputsToFunctions keeps refusing NaN in every column type except '_of_mixed'; no new type. ← Q122: A ("A: Keep refusing (Recommended)")
Why: allowing NaN in '_of_numbers' would make the ~1400 existing calls in other repos quietly check less. The clearer NaN message (W048 part 1) points callers to '_of_mixed' instead.
Affects: W048 part 2 (closed), VDClass request W081 (answer), the next release.

## D090 · 2026-12-10 11:4x PM ET · Sean Brennan
The release of W048 is made after midnight, as DebugTools_2026_12_11, and also carries the README's list of input types brought in line with the code. Sean (Q123, 11:4x PM): "Waiting to finish work in DebugTools before releasing a draft, and waiting for date to change so date isn't confusing if crossing the midnight boundary during release. Are there any other items that may need to go into the release?" ← Q124: B ("B: Rename + README type list")
Affects: installer release name, README, demo, new TEST 20038 (README list checked against the code).

## D091 · 2026-12-11 ~1:15 AM ET · Sean Brennan
checkInputsToFunctions warns (once per type text, not in fast mode) when part of a type text is read by no rule; the same inputs still pass and fail. ← Q127: A ("A: Warn (Recommended)"; first answer, a question: "Are you able to fix?")
Why: misspelled type texts ('1columns_of_numbers', 'nonzero_') silently checked less; a warning tells the caller without stopping their code.
Affects: W045 (built: warning DebugTools:checkInputsToFunctions:unknownTypePart, TEST 20039; hidden check of the 52 outside literal texts: only the 6 known typo texts warn, 13 calls of 1401), the next release.

## D092 · 2026-12-11 ~1:15 AM ET · Sean Brennan
Claude may fix the Code Analyzer messages (W039) while Sean is away, on a claude/ branch, no input or output change, full suite run hidden; the merge waits for Sean. ← Q128: A ("A: Yes, unattended (Recommended)")
Affects: W039 (Someday → done in the next merge request).

## D093 · 2026-12-11 ~1:15 AM ET · Sean Brennan
Three requests go out for the two installed library copies that hold Claude files: CarMesh3D (export-ignore lines), AnimateCar3D (update its CarMesh3D install after a clean release), CollectStudentSubmissions (update its DebugTools install). ← Q129: A ("A: Three requests (Recommended)")
Affects: W049 (sent 1:1x AM 12-11; AnimateCar3D Taken as its W014, 1:17 AM).

## D094 · 2026-12-11 2:55 AM ET · Sean Brennan
MRG3 (W045 warning + W039) is withdrawn and held on its claude/ branch; it joins the next major task's merge request. Sean (2:54 AM): "We just did a merge and release, so why is another one being requested?" ← Q131: A ("A: Hold it (Recommended)")
Why: L015, merges only for completed major tasks, never two back to back.
Affects: W045, W039 (HELD); the installer's proposed release name DebugTools_2026_12_11b is renamed to the later release's date; lesson L026.

## D095 · 2026-12-11 7:31 PM ET · Sean Brennan
Used commit-message files are renamed COMMITTED_<name> in place by the kit's hook after each of Claude's commits; Claude never renames, moves or recycles them by hand. DebugTools' L003 and L011 (move them to pushed\ with a MATLAB script) are retired. Decided by Sean in the Kit (Kit Q245 A: "rename is fine, and perhaps safer than making a rule for deletion"; Q251 A), sent as REQ__Kit_W078 and the Done receipt for REQ_DebugTools_W030; applied here on Sean's word (7:30 PM): "go ahead with the new requests".
Affects: CLAUDE.md Git section, L003, L011, W030 (closed); Q069/Q070 still wait on the Kit's part 2 (people's practice).

## D096 · 2026-12-11 7:36 PM ET · Sean Brennan
W050 (fcn_DebugTools_findCallers, VDClass request W004): the first version finds all six kinds of use, Simulink models included, read from the model file's own text without Simulink (← Q132: A, "A: All six (Recommended)"). RepoCensus is asked first what its census already covers (← Q133: B, "B: Ask RepoCensus first"). No code until it answers (← Q134: "Hold for response from RepoCensus.").
Affects: W050 (BLOCKED on RepoCensus, REQ_DebugTools_W050); W045's warning and W039 stay HELD (D094).

## D097 · 2026-12-12, between 3:12 and 3:25 AM ET · Sean Brennan
fcn_DebugTools_cleanPath and the menu (W051):
- The amount printed is set by Report="none", "oneLine", "summary" or "everyFolder" ← Q135: A.
- Nothing is printed by default; the Templates bootstrap must ask for a report ← Q136: B (Sean, 3:09 AM: "the default would be that the summary is silent").
- The menu's new option is ClearScreen="always", "afterFirst" or "never"; the default is "afterFirst", so a demo's start-up lines stay readable above its first menu ← Q137: A.
- A repo downloaded as a zip (no .git) counts as a repo when it holds a script_demo_*.m file next to a Functions folder, so its folders come off the path too ← Q138: A.
Why: after another course repo was used in the same MATLAB, its folders stayed on the path, and the menu wiped the message that would have shown it (VDClass requests W099 and W100).
Affects: W051, B021, W052 (request to Templates); release DebugTools_2026_12_12 (proposed), which also carries W045's warning and W039 (D094).

## D098 · 2026-12-12, about 4:00 AM ET · Sean Brennan
No search over other repos in DebugTools; such searches run only in RepoCensus, and only their results are passed on. ← Q139, Q140 (answered in his own words): "Any "crawl over folders" functionality should live in RepoCensus - it's extremely dangerous to do such crawls without careful permission setting and content-hiding, as private information could be found accidentally, and easily. DebugTools is the most public repo of all and is therefore the worst candidate for this. Indeed, the results of the crawl that DebugTool needs should be calculated and completed ONLY in RepoCensus, and only the results passed to DebugTools. No functionality should exist in this repo that has these "search over other repos" features, and if any do already exist, please let Sean know so we can migrate them quickly." On W050: "Rewrite this W item (or close it, and add another) according to the prior response, please."
Affects: W050 closed unbuilt, replaced by W053 (request to RepoCensus); D096 superseded; W054 (what already exists here, Q141 to Q143); Goal 2's rescan (D002) moves to RepoCensus; CLAUDE.md; L027.

## D099 · 2026-12-12, read 5:29 AM ET · Sean Brennan
What already exists here (W054):
- The usage file leaves the repo now, with one small merge and release ← Q141: A ("A: Remove it now (Recommended)"). Git history and older zips still hold it.
- The three general folder tools move to RepoCensus ← Q142: "(C) But please keep the function call in DebugTools as a catcher whose only purpose is as an empty shell to do 3 things: tell user that function is deprecated and moved to RepoCensus, 2), and what new function is called inside RepoCensus, and 3) then throws an error. This will require some handoff with RepoCensus, so don't deprecate the functions here until RepoCensus has them ready. These functions aren't used widely, only in a few data processing repos that run these functions typically over large data folder storage areas."
- cleanPath stays as it is for now ← Q143: "(A) but let's put as a Someday item, particularly after RepoCensus is working, to use the census data to decide what to remove or keep, not scans of the computer. Make sense?"
Affects: W054 (release DebugTools_2026_12_12b, proposed), W055 (request to RepoCensus), W057 (Someday), CLAUDE.md. This merge follows the last one closely (L015) because Sean chose it for a privacy reason.

## D100 · 2026-12-13, read 11:54 AM ET · Sean Brennan
DebugTools' test scripts name no other IVSG library, so its dependencies.json stays `[]` and is true by RepoCensus's search too ← Q144: A ("A: Delete the dead lines (Recommended)"). The code lines that would call MapGen, VGraph and Path, all in never-run `if 1==0` blocks, are deleted (9 lines, counted while making the change; the question said 6, from a search that missed calls written without brackets); the other-library names in comments and test text are replaced.
Why: RepoCensus counts a library a repo's tests call as a dependency, and every IVSG repo installs DebugTools, so those libraries would reach every repo (RepoCensus request W010).
Affects: W060; the test scripts of autoInstallRepos, checkInputsToFunctions, testRepoForRelease and the directory-listing functions; the next release.

## D101 · 2026-12-14, read 1:01 PM ET · Sean Brennan
Names longer than 63 characters are recorded as needing MATLAB **R2025a**, the official release, as MathWorks' namelengthmax page gives it ("R2025a: Maximum MATLAB identifier length increased to 2048"). Sean: "The reason for 2024b is likely that the option was released in beta testing, which is open to the public. But not officially. Let's go with the official release: 2025a." (Why one web summary said R2024b is Sean's likely explanation, not checked.)
Why: the example of a minimum release in DebugTools and the template (W058) must name the release users can rely on.
Affects: W058 (its first real example of a blocking feature); any later note to Templates.

## D102 · 2026-12-14, read 1:16 PM ET · Sean Brennan
W062 is closed with no change to the installer ← Q145: A ("Close, no change (Recommended)"). RepoCensus found no two IVSG repo names that give the same flag in R2025b; only releases before R2025a, which cut names at 63 characters, give 2 collisions.
Why: no collision on the release the IVSG repos name (2025b); the old-release limit is recorded in D101 and W058.
Affects: W062.

## D103 · 2026-12-14, read 1:16 PM ET · Sean Brennan
A W-item is queued (W063) to confirm that no DebugTools code sets the installer's folder-named "already installed" flag, and to propose a fix ← Q146: A ("Queue it (Recommended)"). Claude works on it alone; what Templates' bootstrap expects is asked by request, not by reading Templates.
Why: the installer checks that flag to skip a second install, but only a test set it (TEST 20024, part A), so the quick exit may never happen.
Affects: W063; fcn_DebugTools_autoInstallRepos.

## D104 · 2026-12-14, read 1:16 PM ET · Sean Brennan
W058 (the function that checks the MATLAB release against a minimum) goes ahead as a plan only ← Q147: A ("GO for the plan only (Recommended)"). Nothing is built until Sean approves the plan.
Why: the plan's open questions need Sean, and he is here; a real example now exists (D101).
Affects: W058.

## D105 · 2026-12-14, read 1:22 PM ET · Sean Brennan
W058's blocking features are given with the release each first appeared in (`{'dictionary','R2022b'}`); a detailed report lists only those missing from the MATLAB found, and a feature with no release is always listed ← Q148: A ("Feature + its release (Recommended)").
Affects: W058.

## D106 · 2026-12-14, read 1:22 PM ET · Sean Brennan
`fcn_DebugTools_checkMATLABRelease` gets one recorded style exception: no `arguments` block and no `figNum`/`fid` last input, because it must run on old releases to say they are too old ← Q149: A ("Record an exception (Recommended)"). The line goes into `Documents/Claude/style_exceptions.md` when the function is built.
Affects: W058; style_exceptions.md.

## D107 · 2026-12-14, read 1:22 PM ET · Sean Brennan
W058 is tested on real older MATLAB releases, not a faked release (see also D108) ← Q150, Sean's own answer: "Sean can install older versions. Let's set up a W item for this, and stage tests for this accordingly. Sean needs suggestions on which version(s) to install, and confirmation that Claude can access them after install. Of note: unclear if older versions will/can support plugins for Claude access." Becomes W064.
Affects: W058, W064.

## D108 · 2026-12-14, read 1:24 PM ET · Sean Brennan
The W058 plan (`Project_DebugTools\W058\plan_W058.md`, with D105-D107) is approved; Claude builds and tests it on R2025b now, and the merge request waits until the runs on the older releases (W064) pass ← Q151: A ("Approve, build now (Recommended)").
Affects: W058, W064.

## D109 · 2026-12-14, read 2:12 PM ET · Sean Brennan
Claude no longer posts its own commit messages in the chat (L031). Sean: "when Claude posts the commit messages, it can be confusing for Sean because it seems as a passive request for Sean to do the commit himself. If that's not the intent, then please don't share the commit messages. Sean reviews commits at the merge step, typically." Claude reports a commit in one line (hash, branch, file count); a copy/paste box goes out only when Sean is asked to act (merge request, release notes, a commit only Sean can make). Replaces the chat part of the 2026-12-03 rule (made in the owner-commits period, when Sean made every commit).
Affects: CLAUDE.md (Git, "Commit messages in the chat").

## D110 · 2026-12-15, read 1:24 AM ET · Sean Brennan
The five goals Claude drafted when the priorities moved to cards are approved as written (G1 working installs on the MATLAB users run; G2 searches over other repos only in RepoCensus; G3 DebugTools follows the IVSG rules it hands out; G4 both-form inputs and a minimum-MATLAB check; G5 little of Sean's time spent on prompts and waits) ← Q152: A ("Approve as written (Recommended)").
Affects: work_queue.md (Goals; every card's Goal line).

## D111 · 2026-12-15, read 3:05 AM ET · Sean Brennan
RepoCensus's request W029 (require MATLAB R2025a in the installer, because older releases cut names at 63 characters and 2 groups of repo names then share the installer's flag) is taken as W065, built after W063 ← Q153: A ("Take it, after W063 (Recommended)"). If W063 keeps the folder flag and sets it, the installer stops on releases older than R2025a with a plain message; if W063 removes the flag, Claude asks Sean again before requiring R2025a. The template's minimum release goes to Templates by request. The decision behind the request was Sean's in RepoCensus's session (its D048); this is his confirmation here.
Why: Sean prefers a minimum release to changed flag names; W063 found the flag may never be set, so the minimum may not be needed for it.
Supersedes: D102 in part (D102 closed W062 with no installer change; the installer may now get a release check).
Affects: W065, W063; fcn_DebugTools_autoInstallRepos; a request to Templates.

## D112 · 2026-12-15, read 3:40 AM ET · Sean Brennan
VertexSkeleton's request W026 (its demo navigator, offered as `fcn_DebugTools_demoPanels`) is taken as W066, plan first ← Q154: A ("Take it, plan first (Recommended)"). Nothing is built before Sean approves the plan. Claude may read the two files of the request's copy, read only, from the one folder Sean approved (Q155: A, "Approve the scratch folder (Recommended)"; the path is in CLAUDE.local.md).
Why: a shared navigator lets demos in every repo be pointed to step by step and tested hidden; it is DebugTools' first window-based function, so the plan checks that hidden runs open no window.
Affects: W066; a new function and test script in `Functions/`; README; a note to Templates.

## D113 · 2026-12-22, read 9:05 PM ET · Sean Brennan
Templates owns the demo navigator VertexSkeleton offered; DebugTools closes W066 without building it and declines VertexSkeleton's request W026, pointing to Templates ← Q156: A ("Templates (Recommended)").
Why: avoids two copies; Templates wrote on 2026-12-16 (its request W037) that it is taking it.
Supersedes: D112.
Affects: W066; the receipts to VertexSkeleton (W026) and Templates (W037).

## D114 · 2026-12-22, read 9:05 PM ET · Sean Brennan
`fcn_DebugTools_checkInputsToFunctions` keeps working unchanged and is marked "not for new code" in its header and the README, which point to MATLAB's own checks; it prints no notice ← Q157: A ("Keep, mark as old (Recommended)").
Why: other repos call it (1401 calls in the 2026-12-11 scan), so removing it would break them.
Affects: W069; the function's header; README, "Checking inputs to functions".

## D115 · 2026-12-22, read 9:05 PM ET · Sean Brennan
The older MATLAB releases are not installed yet; Claude resumes MATLAB (R2025b only) and git's network ← Q158: B ("Not installed, resume"). Ends the pause of 2026-12-15 3:44 AM.
Affects: W064, W058 (its merge condition, D108, is still not met).

## D116 · 2026-12-22, 10:37 PM ET · Sean Brennan
The whole `claude/` branch is merged now, `fcn_DebugTools_checkMATLABRelease` included, with its notes saying it is tested on R2025b only ← Q159: A ("Merge all now").
Why: the older releases are not installed yet, Claude knows of no code that calls the function yet, and the PlotRoad and VDCore fixes need a release.
Supersedes: D108 in part (the merge no longer waits for the older-release runs; those runs stay planned, W064).
Affects: W058, W064, W067, W068, W069; release DebugTools_2026_12_22 (name proposed by Claude).

## D117 · 2026-12-23, read 1:17 AM ET · Sean Brennan
The order of work: T009 (Sean looks at install lines and menus in a real MATLAB), then W063 (the installer's quick exit), W056 (release check: long demo histories), then the RepoCensus usage reports (new card W070) ← Q160: "Card #4, then A, B, and C".
Affects: the cards' ranks; branch `claude/2026-12-23-DebugTools-T009-W063-installer`.

## D118 · 2026-12-23, between 1:28 and 1:48 AM ET · Sean Brennan
The installer's "already installed" quick exit and its folder-named flag are removed; what is installed is read from the repo's Utilities folder each time ← Q161: A ("Remove, check the disk (Recommended)").
Why: the flag was never set, a working one would save about 1 second and leave a repo without its libraries after a switch, and flags kept in memory caused B022.
Affects: W063, B022; `fcn_DebugTools_autoInstallRepos` (its flagForceInstalls input is still accepted but no longer used), its test script, README.

## D119 · 2026-12-23, between 1:28 and 1:48 AM ET · Sean Brennan
The installer does not require MATLAB R2025a; W065 is closed and RepoCensus's request W029 declined ← Q162: A ("No, close W065 (Recommended)").
Why: the requirement was only for the folder-named flag, which is gone.
Supersedes: D111.
Affects: W065; the receipt to RepoCensus; no request to Templates.

## D120 · 2026-12-23, 2:22 AM ET · Sean Brennan
The installer fix (W063, B022) is released together with W056, in one merge request ← Q163: A ("Together with W056").
Affects: W063, W056; MRG8.

## D121 · 2026-12-23, read 2:24 AM ET · Sean Brennan
W056's plan (`Project_DebugTools\W056\plan_W056.md`): the last release's date comes from GitHub, or from the README's release notes when GitHub gives none ← Q164: A ("GitHub, else README (Recommended)"); a past release's history entry may have at most 6 lines below its date line ← Q165: A ("6 lines (Recommended)").
Affects: W056; `fcn_DebugTools_testRepoForRelease` (`maxSummaryLines`).

## D122 · 2026-12-23, read 2:24 AM ET · Sean Brennan
The same release warns when a repo calls DebugTools but does not list it in dependencies.json ← Q166: A ("Yes, same release (Recommended)"). This confirms here the rule Templates reported (its request W047, Templates D036): replace the calls with MATLAB's own functions where practical, otherwise list DebugTools like any library.
Supersedes: the older rule "DebugTools is never listed" (README, dependencies.json).
Affects: W069; the release check, README, `fcn_DebugTools_readDependencyList`'s header; every repo that calls DebugTools with an empty list.

## D123 · 2026-12-23, between 2:41 and 3:07 AM ET · Sean Brennan
All four items Claude proposed from RepoCensus's usage reports are taken: test old installer copies (W072), a README table of MATLAB replacements for common DebugTools calls (W073), settle B017 (W074), mark `fcn_DebugTools_installDependencies` "not for new code" (W075) ← Q167: A, B, C and D.
Affects: W070, W072 to W075.

## D124 · 2026-12-23, 3:34 AM ET · Sean Brennan
In fast mode (fid = -1), `printNumeredDirectoryList`, `printDirectoryListing` and `debugPrintTableToNCharacters` print nothing; every other call prints as before ← Q168: A ("Yes, print nothing"). The release waits until RepoCensus says which calls pass -1.
Why: the IVSG fast-mode rule.
Supersedes: D081 (B017 left as is for now).
Affects: W074, B017; the three functions, their tests and headers.

## D125 · 2026-12-23, read 4:54 AM ET · Sean Brennan
The fast-mode fix is released although 4 calls of `printDirectoryListing` in private repos could not be ruled out as passing -1 ← Q170: A ("Yes, release (Recommended)").
Why: a caller that does pass -1 loses only a printed folder listing.
Affects: W074, B017; release DebugTools_2026_12_23b (name proposed by Claude).

## D126 · 2026-12-23, 5:29 AM ET · Sean Brennan
The README's table of MATLAB replacements is released as written, after its column checks were corrected for empty arrays (82bb4ae) ← Q169: A ("Yes, as written").
Affects: W073; README, "Using MATLAB's own functions instead"; release DebugTools_2026_12_23b.

## D127 · 2026-12-24, 1:24 AM ET · Sean Brennan
W057 is dropped: `fcn_DebugTools_cleanPath` keeps deciding by looking at the folders already on the path, not from RepoCensus's data. "Drop W057 and close the card".
Why (Claude's points, given just before): RepoCensus is private and cleanPath runs on students' computers, so its list would have to be published and kept up to date; the folder check would still be needed for repos not on the list; no open bug asks for it.
Affects: W057 closed unbuilt; replaces the Someday part of D099 (Q143).

## D128 · 2026-12-24, about 11:00 PM ET · Sean Brennan
The release check, `fcn_DebugTools_testRepoForRelease`, ends with a count of passed and failed test sections and the names of the failed ones, and returns the test results as an optional third output ← Q172: A ("Count + output (Recommended)"). A failed section does not stop the check with an error (option C, not chosen).
Why: a failure was easy to miss, and an automatic run could not detect it (Templates' request W056).
Affects: W076; released with the next DebugTools release (L033).

## D129 · 2026-12-24, 11:32 PM ET · Sean Brennan
W076 is merged and released now instead of waiting for a later release: "Let's merge and prep a release now so we can close Card #1."
Affects: W076, MRG11; release DebugTools_2026_12_24 (name proposed by Claude), which also carries the notes that checkMATLABRelease is tested on R2019a and R2024b.

## D130 · 2026-12-24, 11:47 PM ET · Sean Brennan
The 158 failing test sections are fixed in the test scripts, not by changing how the release check runs them: "GO W077, fix the test scripts (option 1)".
Why (Claude's point, given just before): every failed section still gets named, and the check stays the same for every repo that uses it.
How (Claude's choice): variables used by most sections stand above the first %% title, which MATLAB runs before every section; the others are set again in the section that uses them.
Affects: W077; 37 test scripts, README.
