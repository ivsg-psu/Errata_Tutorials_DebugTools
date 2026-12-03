# Work queue: DebugTools   (updated 2026-12-02)
Next IDs: Q009 · S001 · W001 · D004 · T001 · B001 · L001 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- 

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- 

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Done (last two weeks)
- 2026-12-02 Project set up from Claude_BrennanStarterKit (core, matlab).
- 2026-12-02 Q001: A (Sean, 22:52): fill in CLAUDE.md. Draft written by Claude from README, demo script and Functions; review is Q002.
- 2026-12-02 Q004: A (Sean, 22:55): branch `claude/2026-12-02-kit-setup` from origin/main; Sean is creating it.
- 2026-12-02 Q005: B (Sean, 22:59): branch updated from main; now at f03309b = origin/main, kit files intact.
- 2026-12-02 Q002: C (Sean, 23:03): rewrite parts of the CLAUDE.md draft; which parts is Q006. (E items under review: no Never-open files; no large data; `Installer/` missing; `script_test_all_functions.m` = older form of `fcn_DebugTools_testRepoForRelease`.)
- 2026-12-02 Q003: answered 23:42 by D003 (IVSG root approved read-only). Q006: superseded by D002 (rewrite CLAUDE.md after the scan; review is Q007).
- 2026-12-02 G1 (D002): scan of 120 repos → `Documents/Documentation_DebugTools_usageAcrossRepos.md`; CLAUDE.md rewritten from it. No work items made from the scan (Sean's instruction).
- 2026-12-02 G2 (D002): commit 2c47ef0 checked by reading: all 5 files present and as described; tests not re-run tonight. Finding → Q008.
- 2026-12-03 Q007: A (Sean, 00:02): rewritten CLAUDE.md approved; commit and push claude/2026-12-02-kit-setup.
- 2026-12-03 Q008: C (Sean, 00:02): leave the installer's old online check: "The fixes with the skills catch this and fix. It's staged for fix next."
- 2026-12-03 Q009: A (Sean, 00:06): merge claude/2026-12-02-kit-setup (commit 4241424) by pull request, Squash and merge, Delete branch. Not yet merged at 00:06.
