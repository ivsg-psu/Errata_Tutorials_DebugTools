# Style exceptions (approved by the repo owner; see matlab-ivsg-style §5)

| Rule | Path | Reason | Approved by | Date |
|---|---|---|---|---|
| MUST 6 bootstrap block verbatim | script_demo_DebugTools.m | DebugTools is the source of the IVSG BOOTSTRAP block and of fcn_DebugTools_autoInstallRepos, not a user of them; its demo puts its own folders on the path with a short setup inside the template layout (D014) | Sean Brennan | 2026-12-03 |
| MUST 6 Installer copy | Installer/ (not present) | Same reason: "DebugTools is intended to be the source for all bootstrap an autoInstallRepos operations, not a recipient. It's the only exception." Nothing in DebugTools would use the copy (D015) | Sean Brennan | 2026-12-03 |
| README template v1.0 content (repo-migration reference row 16; not a MUST) | README.md | No "IVSG template: README" version line: the README keeps its own layout, read by students on GitHub (D012, KIT-D050) | Sean Brennan | 2026-12-03 |
| README template v1.0 content (repo-migration reference row 16; not a MUST) | README.md | Release notes are under the existing heading "Major release versions", not "Release notes" (D012, KIT-D050) | Sean Brennan | 2026-12-03 |
| README template v1.0 content (repo-migration reference row 16; not a MUST) | README.md | No "Calling Convention" (Name=Value) section yet; it comes with the Name=Value work (D002 goal 4, D009) | Sean Brennan | 2026-12-03 |
| MUST 3 function layout (arguments block; figNum/fid last input) | Functions/fcn_DebugTools_checkMATLABRelease.m | It must run on the old MATLAB releases it reports on, or it fails before it can say "too old": no arguments block (R2019b), options read by hand from varargin, and no figNum/fid input (Report='None' is its quiet mode). Its test script follows the same old-syntax rule (W058, D106 ← Q149: A) | Sean Brennan | 2026-12-14 |
