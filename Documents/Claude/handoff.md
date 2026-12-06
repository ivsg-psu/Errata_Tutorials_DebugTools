# Handoff — 2026-12-06 00:5x ET
Was doing: W017 (the dependencies.json rules settled by hand-made test files; plan `C:\Users\snb10\Desktop\Claude\Project_DebugTools\W012\plan_W012_part2_format_and_cases.md`) on branch `claude/2026-12-06-DebugTools-W017-format-cases` (from main c5a1e0b, PR #12 = W016 + records, D045). Done in the branch, uncommitted.
Files touched (uncommitted): Functions fcn_DebugTools_readDependencyList.m, fcn_DebugTools_autoInstallRepos.m and both test scripts; README.md (dependencies.json rules); script_demo_DebugTools.m (revision entry, release in progress); new Data/dependencies_example.json; Documents/Claude decisions.md (D045), work_queue.md (W017), this file. Staged copies and fingerprints: `C:\Users\snb10\Desktop\Claude\Project_DebugTools\W017\staged\`.
Running now: nothing.
Tests (hidden, from the repo, 00:5x): reader ALL PASSED 0.5 s; installer PASSED 80.7 s, 0 API requests. Not run: the online path from a failed GitHub lookup to the new "GitHub gave no release" error (it would spend an API request); only its text is tested (TEST 20023).
Next step: Sean commits W017 (message in the chat); merge when convenient; release later. Then W018: the RepoCensus starting brief (plan step 7).
Open questions: Q032 (Claude's stray `s_ok_ignored` in the shared MATLAB)
Waiting on the user: commit of W017; commit of the 2 Templates request files in the Templates repo.
Rule (L007): one hand on the working folder at a time; Claude says when it starts and stops writing; Sean does not switch branches meanwhile.
Lesson of this session (00:4x): a test that checks "the copy matches the real function" must read the files MATLAB actually runs; TEST 20008 read Functions\ only and so checked the repo against itself while staged copies were tested. Fixed in the test (`which`).
Not tested: the 10 interactive test scripts; the full demo since W016.
Reference: runners `C:\Users\snb10\Desktop\Claude\Project_DebugTools\scratch\claudeRun_testW017.m` ('staged', 'repo', 'repoOnly'); helpers `stage_files.py`, `copy_back_staged.py`, `copy_internal_block.py`.
