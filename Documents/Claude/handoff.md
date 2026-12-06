# Handoff — 2026-12-05 23:5x ET
Was doing: W012's next step, rethought with Sean 21:27–23:47. Rescan of the IVSG root (288 repos, all five missing libraries now cloned): `C:\Users\snb10\Desktop\Claude\Project_DebugTools\W012\dependency_proposal_2026-12-05_b.md`. Then a design discussion that replaced plan 4.3 (change requests to every library): D038 (PlotWorkZone is the real repo), D039 (student repos under students' own accounts), D040 (index stays local; public-only dependencies; "fix what we can"), D041 (crawler in a new private repo; output never committed; format stays in DebugTools), D042 (name: RepoCensus), D043 (no-file message only with the debug flag), D044 (no version number in dependencies.json).
Files touched (uncommitted, on branch `claude/2026-12-05-DebugTools-W016-cleanPath-in-demo`): Documents/Claude decisions.md (D038–D044), work_queue.md (ledger; W012 note; new W017, W018), this file.
Running now: nothing.
Next step: Sean commits these records (message in the chat), then makes a new branch for W017. Claude then writes the new test cases first (plan `C:\Users\snb10\Desktop\Claude\Project_DebugTools\W012\plan_W012_part2_format_and_cases.md`, step 3), staged and run hidden, then the reader changes, README section, example file. After W017: the RepoCensus brief (W018).
Open questions: Q032 (Claude's stray `s_ok_ignored` in the shared MATLAB)
Waiting on the user: commit of the records; a branch for W017; commit of the 2 Templates request files in the Templates repo.
Rule (L007): one hand on the working folder at a time; Claude says when it starts and stops writing; Sean does not switch branches meanwhile.
Not tested: the 10 interactive test scripts; the full demo after W016.
Reference: plans `...\W012\plan_W012.md` (part 1, released) and `plan_W012_part2_format_and_cases.md`; scan scripts `...\scratch\scan_library_dependencies.py`, `make_dependency_table.py`, `check_rescan.py`.
