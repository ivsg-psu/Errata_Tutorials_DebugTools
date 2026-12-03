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
