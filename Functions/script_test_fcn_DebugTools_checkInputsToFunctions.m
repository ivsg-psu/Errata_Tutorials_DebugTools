% script_test_fcn_DebugTools_checkInputsToFunctions
% Tests: fcn_DebugTools_checkInputsToFunctions
%
% IVSG template: test script v1.0 (2026-11-29)


% REVISION HISTORY:
% 
% 2021_06_20 by S. Brennan
% - first write of script
% 
% 2021_07_07 by S. Brennan
% - modified to allow variable input types
% 
% 2022_04_03 by S. Brennan
% - added Path variable types
% 
% 2023_01_16 by S. Brennan
% - added narginchk
% - fixed dbstack error to match error to source function
% - added char type
% - added string type
% - added DoesFileExist type
% - added DoesDirectoryExist type
% - improved documentation
% 
% 2025_07_10 by S. Brennan
% - added NorMorecolumn_of_numbers type and tests
% - added structure comparison to see if bug with structure testing
% - commented out traversal and traversals type to deprecate Path library
%    usage of these
% - added numeric testing
% - updated output options listing
% 
% 2025_07_18 by S. Brennan
% - added positive and strictly positive variable checking to
%    checkInputsToFunctions
% 
% 2025_11_06 by S. Brennan
% - added 'column_of_mixed' example to demonstrate nan inputs on
%    % 2_column_of_numbers
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2025_12_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_checkInputsToFunctions
%   % * Added char_string format check cases
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W027 c)
%   % * The template's layout: DEMO, TEST, FAST and BUG sections with
%   %   % their banners. The listing of every type is DEMO 10001; a new
%   %   % DEMO 10002 shows a wrong input and the error it gives. Each
%   %   % existing success case is a numbered TEST case (20001-20027),
%   %   % unchanged inside. New TEST 20028 checks that a few of the fail
%   %   % conditions below really stop with an error. New FAST 80001-80003.
%   % * The "IVSG template: test script v1.0" line added (W027 e); no change to the code
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W026 C, W044, B019)
%   % * DEMO 10001 gets the list with ([], ''): the first two inputs are
%   %   % now required (D086). New DEMO 10003: RequiredLength= and
%   %   % LikeStructure= given by name
%   % * New TEST 20029-20031: positional, Name=Value, 'Name',value and any
%   %   % case give the same result; 20032: wrong ways stop with an error;
%   %   % 20033: text in the first two inputs is never read as an option;
%   %   % 20034: the error names the caller's variable and starts at the
%   %   % caller; 20035: replay of results recorded from the old copy
%   % * New FAST 80004 (FigNum=-1 by name); BUG 90001 guards B019
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W043)
%   % * New TEST 20036: an input passed as a value is called "the given
%   %   % input" in the message (the name was blank); a named variable is
%   %   % still named
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W048)
%   % * New TEST 20037: the NaN error names the first row holding a NaN
%   %   % and the '_of_mixed' type text to use; that text then passes
%   % * New TEST 20038: every type the function lists, name and
%   %   % description, appears in the README's copy of the list (Q124)
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W045)
%   % * New TEST 20039: a type text with a part no rule reads warns once,
%   %   % naming the part; fast mode and the listed types never warn
%
% 2026_12_13 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_checkInputsToFunctions (W060, D100)
%   % * New TEST 20040 and 20041: the traversal and traversals types pass
%   %   % a made-up traversal (fcn_INTERNAL_makeTraversal). They replace
%   %   % commented-out cases and never-run fail cases that called the
%   %   % Path library, so this test names no other library

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (add to-do items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: list every type the function can check
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: list every type the function can check\n', figNum);
%   ______     _            ____        _   _
%  |  ____|   | |          / __ \      | | (_)
%  | |__   ___| |__   ___ | |  | |_ __ | |_ _  ___  _ __  ___
%  |  __| / __| '_ \ / _ \| |  | | '_ \| __| |/ _ \| '_ \/ __|
%  | |___| (__| | | | (_) | |__| | |_) | |_| | (_) | | | \__ \
%  |______\___|_| |_|\___/ \____/| .__/ \__|_|\___/|_| |_|___/
%                                | |
%                                |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=EchoOptions
% Any call with an output returns the list; ([], '') is the shortest one
options = fcn_DebugTools_checkInputsToFunctions([], '');
fprintf(1,'Here are a listing of all active input checking options: \n');
for ith_option = 1:length(options)
    fprintf('\t"%s"\n',options(ith_option).name)
    fprintf('\t\t%s\n',options(ith_option).description)
end
assert(isstruct(options) && ~isempty(options));
assert(all(isfield(options, {'name','description'})));

%% DEMO case: a right input passes quietly, a wrong one stops with an error
figNum = 10002;
fprintf(1,'Figure %.0f: DEMO case: a right input passes quietly, a wrong one stops with an error\n', figNum);

% Two columns of numbers: passes, nothing is printed
fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers');

% Three columns where two are needed: stops with an error that says why
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions([4 1 2; 3 0 2], '2column_of_numbers'));
assert(~isempty(errorMessage));

%% DEMO case: optional inputs given by name
figNum = 10003;
fprintf(1,'Figure %.0f: DEMO case: optional inputs given by name\n', figNum);

% Two columns of numbers, with 2 rows or more
pathPoints = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(pathPoints, '2column_of_numbers', RequiredLength=[2 3]);

% A structure that must have the fields of a template (extra fields are fine)
templateStructure = struct('id', [], 'color', []);
myStructure = struct('id', 1, 'color', 'red', 'size', 3);
fcn_DebugTools_checkInputsToFunctions(myStructure, 'likestructure', LikeStructure=templateStructure);

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2. The success cases below are grouped by type; the
% matching failures are in "Fail conditions", and a few of them are run
% in the last TEST case.

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% positive_
%                  _ _   _
%                 (_) | (_)
%  _ __   ___  ___ _| |_ ___   _____
% | '_ \ / _ \/ __| | __| \ \ / / _ \
% | |_) | (_) \__ \ | |_| |\ V /  __/
% | .__/ \___/|___/_|\__|_| \_/ \___|
% | |                             ______
% |_|                            |______|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=positive_

%% TEST case: positive_ type (success)
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: positive_ type (success)\n', figNum);
column_of_numbers_test = 4;
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_');

column_of_numbers_test = [4; 3; 2];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_');

column_of_numbers_test = [4 0; 1 3; 2 0];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_',3);

%% strictlypositive_
%      _        _      _   _                       _ _   _
%     | |      (_)    | | | |                     (_) | (_)
%  ___| |_ _ __ _  ___| |_| |_   _ _ __   ___  ___ _| |_ ___   _____
% / __| __| '__| |/ __| __| | | | | '_ \ / _ \/ __| | __| \ \ / / _ \
% \__ \ |_| |  | | (__| |_| | |_| | |_) | (_) \__ \ | |_| |\ V /  __/
% |___/\__|_|  |_|\___|\__|_|\__, | .__/ \___/|___/_|\__|_| \_/ \___|
%                             __/ | |                             ______
%                            |___/|_|                            |______|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=strictlypositive_

%% TEST case: strictlypositive_ type (success)
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: strictlypositive_ type (success)\n', figNum);
column_of_numbers_test = [1 2; 3 4];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'strictlypositive_');

%% squarematrix_
 %                                                 _        _      
 %                                                | |      (_)     
 %  ___  __ _ _   _  __ _ _ __ ___ _ __ ___   __ _| |_ _ __ ___  __
 % / __|/ _` | | | |/ _` | '__/ _ \ '_ ` _ \ / _` | __| '__| \ \/ /
 % \__ \ (_| | |_| | (_| | | |  __/ | | | | | (_| | |_| |  | |>  < 
 % |___/\__, |\__,_|\__,_|_|  \___|_| |_| |_|\__,_|\__|_|  |_/_/\_\
 %         | |                                                     
 %         |_|                                                     
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=squarematrix&x=none&v=3&h=4&w=80&we=false

%% TEST case: squarematrix_ type (success)
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: squarematrix_ type (success)\n', figNum);
squarematrix_test = 4;
fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_');

squarematrix_test = [4 1; 3 2];
fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_');

squarematrix_test = [4 0 0; 1 3 0; 2 0 1];
fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_',3);

%% 1column_of_numbers
% 
%   __           _                               __                       _                   
%  /_ |         | |                             / _|                     | |                  
%   | | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___ 
%   | |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%   | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%   |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%                                     ______   ______                                         
%                                    |______| |______|                                        
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs

%% TEST case: column_of_numbers type (success)
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: column_of_numbers type (success)\n', figNum);
column_of_numbers_test = 4;
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers');

column_of_numbers_test = [4; 3; 2];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers');

column_of_numbers_test = [4; 3; 2];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers',3);

%% positive_column_of_numbers
% 
%                   _ _   _            __           _                               __                       _                   
%                  (_) | (_)          /_ |         | |                             / _|                     | |                  
%   _ __   ___  ___ _| |_ ___   _____  | | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___ 
%  | '_ \ / _ \/ __| | __| \ \ / / _ \ | |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%  | |_) | (_) \__ \ | |_| |\ V /  __/ | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%  | .__/ \___/|___/_|\__|_| \_/ \___| |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%  | |                             ______                                ______   ______                                         
%  |_|                            |______|                              |______| |______|                                        
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs

%% TEST case: column_of_numbers type (success)
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: column_of_numbers type (success)\n', figNum);
column_of_numbers_test = 4;
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_1column_of_numbers');

column_of_numbers_test = [4; 3; 2];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_1column_of_numbers');

column_of_numbers_test = [4; 3; 2];
fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_1column_of_numbers',3);



%% 2column_of_mixed
%  ___           _                               __           _              _
% |__ \         | |                             / _|         (_)            | |
%    ) |___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __ ___  ___  _____  __| |
%   / // __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ ` _ \| \ \/ / _ \/ _` |
%  / /| (_| (_) | | |_| | | | | | | | | || (_) | | | | | | | | |>  <  __/ (_| |
% |____\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_| |_|_/_/\_\___|\__,_|
%                                     ______   ______
%                                    |______| |______|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=2column_of_mixed&x=none&v=4&h=4&w=80&we=false

%% TEST case: column_of_mixed type (success)
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: column_of_mixed type (success)\n', figNum);
Twocolumn_of_numbers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_mixed');

Twocolumn_of_numbers_test = [4 1; 3 0; nan nan; 2 5];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_mixed');


%% 2column_of_numbers
% 
%   ___           _                               __                       _                   
%  |__ \         | |                             / _|                     | |                  
%     ) |___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___ 
%    / // __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%   / /| (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%  |____\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%                                      ______   ______                                         
%                                     |______| |______|                                        
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs

%% TEST case: column_of_numbers type (success)
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: column_of_numbers type (success)\n', figNum);
Twocolumn_of_numbers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers');

Twocolumn_of_numbers_test = [4 1; 3 0; 2 5];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers');

Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',3);

% Minimum length is 2 or greater
Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[2 3]);

% Maximum length is 5 or less
Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[5 4]);

% Maximum length is 3
Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[3 3]);


%% 2or3column_of_numbers
% 
%   ___           ____            _                               __                       _                   
%  |__ \         |___ \          | |                             / _|                     | |                  
%     ) |___  _ __ __) | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___ 
%    / // _ \| '__|__ < / __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%   / /| (_) | |  ___) | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%  |____\___/|_| |____/ \___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%                                                      ______   ______                                         
%                                                     |______| |______|                                        
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs


%% TEST case: column_of_numbers type (success)
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: column_of_numbers type (success)\n', figNum);
% Test 1 by 2
TwoOrThreeColumn_of_numbers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

% Test 1 by 3
TwoOrThreeColumn_of_numbers_test = [4 2 1];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

% Test multiple points - 2 columns
TwoOrThreeColumn_of_numbers_test = [4 1; 3 0; 2 5];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

% Test multiple points - 3 columns
TwoOrThreeColumn_of_numbers_test = [4 1 3; 3 0 5; 2 5 7];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

% Test specified length - 2 columns
TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',3);

% Test specified length - 3 columns
TwoOrThreeColumn_of_numbers_test = [4 1 5; 3 9 5; 2 7 5];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',3);

% Minimum length is 2 or greater - 2 columns
TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[2 3]);

% Minimum length is 2 or greater - 3 columns
TwoOrThreeColumn_of_numbers_test = [4 1 5; 3 9 5; 2 7 5];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[2 3]);

% Maximum length is 5 or less - 2 column
TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[5 4]);

% Maximum length is 5 or less - 3 column
TwoOrThreeColumn_of_numbers_test = [4 1 4; 3 9 4; 2 7 4];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[5 4]);

% Length MUST be 3 - 2 column
TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[3 3]);

% Length MUST be 3 - 3 column
TwoOrThreeColumn_of_numbers_test = [4 1 3; 3 9 3; 2 7 3];
fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[3 3]);

%% NtoMcolumn_of_numbers
%   _   _            __  __           _                               __                       _                   
%  | \ | |          |  \/  |         | |                             / _|                     | |                  
%  |  \| | ___  _ __| \  / | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___ 
%  | . ` |/ _ \| '__| |\/| |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%  | |\  | (_) | |  | |  | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%  |_| \_|\___/|_|  |_|  |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%                                                          ______   ______                                         
%                                                         |______| |______|                                        
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=NorMcolumn_of_numbers
%% TEST case: N to M column_of_numbers type (success)
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: N to M column_of_numbers type (success)\n', figNum);
% Test 1 by 2
NorMColumn_of_numbers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2or4column_of_numbers');

% Test 1 by 3
NorMColumn_of_numbers_test = [4 2 1];
fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2or4column_of_numbers');


%% NorMorecolumn_of_numbers
%
%  _   _            __  __                          _                               __                       _
% | \ | |          |  \/  |                        | |                             / _|                     | |
% |  \| | ___  _ __| \  / | ___  _ __ ___  ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
% | . ` |/ _ \| '__| |\/| |/ _ \| '__/ _ \/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
% | |\  | (_) | |  | |  | | (_) | | |  __/ (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
% |_| \_|\___/|_|  |_|  |_|\___/|_|  \___|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%                                                                        ______   ______
%                                                                       |______| |______|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=NorMorecolumn_of_numbers

%% TEST case: N or more column_of_numbers type (success)
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: N or more column_of_numbers type (success)\n', figNum);
% Test 2 or more with 2 columns
NorMColumn_of_numbers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2orMorecolumn_of_numbers');

% Test 2 or more with 4 columns
NorMColumn_of_numbers_test = [4 2 1 4];
fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2orMorecolumn_of_numbers');


%% 2column_of_integers
% 
% 
%   ___           _                               __ _       _                           
%  |__ \         | |                             / _(_)     | |                          
%     ) |___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ _ __ | |_ ___  __ _  ___ _ __ ___ 
%    / // __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| | '_ \| __/ _ \/ _` |/ _ \ '__/ __|
%   / /| (_| (_) | | |_| | | | | | | | | || (_) | | | | | | | ||  __/ (_| |  __/ |  \__ \
%  |____\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_|_| |_|\__\___|\__, |\___|_|  |___/
%                                      ______   ______                __/ |              
%                                     |______| |______|              |___/               
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs

%% TEST case: 2column_of_integers type (success)
figNum = 20011;
fprintf(1,'Figure %.0f: TEST case: 2column_of_integers type (success)\n', figNum);
Twocolumn_of_integers_test = [4 2];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers');

Twocolumn_of_integers_test = [4 1; 3 0; 2 5];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers');

Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',3);

% Minimum length is 2 or greater
Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[2 3]);

% Maximum length is 5 or less
Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[5 4]);

% Maximum length is 3
Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[3 3]);

%% Numbers Types
%
%             __                       _
%            / _|                     | |
%       ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
%      / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
%     | (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
%      \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
%  ______   ______
% |______| |______|
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=_of_numbers

%% TEST case: Basic numbers test
figNum = 20012;
fprintf(1,'Figure %.0f: TEST case: Basic numbers test\n', figNum);
Numbers_test = [0 1 -1 inf -inf nan];
fcn_DebugTools_checkInputsToFunctions(Numbers_test, '_of_numbers');



%% Char Types
%    _____ _                    
%   / ____| |                   
%  | |    | |__   __ _ _ __ ___ 
%  | |    | '_ \ / _` | '__/ __|
%  | |____| | | | (_| | |  \__ \
%   \_____|_| |_|\__,_|_|  |___/
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Chars                              

%% TEST case: Basic character test
figNum = 20013;
fprintf(1,'Figure %.0f: TEST case: Basic character test\n', figNum);
Chars_test = 'abcdefg';
fcn_DebugTools_checkInputsToFunctions(Chars_test, '_of_chars');
                              

%% String Types
%    _____ _        _                 
%   / ____| |      (_)                
%  | (___ | |_ _ __ _ _ __   __ _ ___ 
%   \___ \| __| '__| | '_ \ / _` / __|
%   ____) | |_| |  | | | | | (_| \__ \
%  |_____/ \__|_|  |_|_| |_|\__, |___/
%                            __/ |    
%                           |___/     
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Strings

%% TEST case: Basic string test
figNum = 20014;
fprintf(1,'Figure %.0f: TEST case: Basic string test\n', figNum);
String_test = "abcdefg";
fcn_DebugTools_checkInputsToFunctions(String_test, '_of_strings');

%% Char_String Types
 %   _____   _                                _____   _            _                       
 %  / ____| | |                              / ____| | |          (_)                      
 % | |      | |__     __ _   _ __           | (___   | |_   _ __   _   _ __     __ _   ___ 
 % | |      | '_ \   / _` | | '__|           \___ \  | __| | '__| | | | '_ \   / _` | / __|
 % | |____  | | | | | (_| | | |              ____) | | |_  | |    | | | | | | | (_| | \__ \
 %  \_____| |_| |_|  \__,_| |_|             |_____/   \__| |_|    |_| |_| |_|  \__, | |___/
 %                                  ______                                      __/ |      
 %                                 |______|                                    |___/    
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Char_Strings&x=none&v=3&h=0&w=80&we=false

%% TEST case: Basic char_string test (pass as string)
figNum = 20015;
fprintf(1,'Figure %.0f: TEST case: Basic char_string test (pass as string)\n', figNum);

CharString_test = "abcdefg";
fcn_DebugTools_checkInputsToFunctions(CharString_test, '_of_char_strings');

%% TEST case: Basic char_string test (pass as character)
figNum = 20016;
fprintf(1,'Figure %.0f: TEST case: Basic char_string test (pass as character)\n', figNum);

CharString_test = 'abcdefg';
fcn_DebugTools_checkInputsToFunctions(CharString_test, '_of_char_strings');

%% DoesFileExist
% 
%   ______ _ _      ______      _     _   
%  |  ____(_) |    |  ____|    (_)   | |  
%  | |__   _| | ___| |__  __  ___ ___| |_ 
%  |  __| | | |/ _ \  __| \ \/ / / __| __|
%  | |    | | |  __/ |____ >  <| \__ \ |_ 
%  |_|    |_|_|\___|______/_/\_\_|___/\__|
%                                         
%                                         
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=FileExist

%% TEST case: Basic file test
figNum = 20017;
fprintf(1,'Figure %.0f: TEST case: Basic file test\n', figNum);
FileExist_test = 'fcn_DebugTools_checkInputsToFunctions.m';
fcn_DebugTools_checkInputsToFunctions(FileExist_test, 'DoesFileExist');


%% DoesDirectoryExist
%
%   _____  _               _                   ______      _     _
%  |  __ \(_)             | |                 |  ____|    (_)   | |
%  | |  | |_ _ __ ___  ___| |_ ___  _ __ _   _| |__  __  ___ ___| |_
%  | |  | | | '__/ _ \/ __| __/ _ \| '__| | | |  __| \ \/ / / __| __|
%  | |__| | | | |  __/ (__| || (_) | |  | |_| | |____ >  <| \__ \ |_
%  |_____/|_|_|  \___|\___|\__\___/|_|   \__, |______/_/\_\_|___/\__|
%                                         __/ |
%                                        |___/
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=DirectoryExist

%% TEST case: Basic directory test
figNum = 20018;
fprintf(1,'Figure %.0f: TEST case: Basic directory test\n', figNum);
DirectoryExist_test = pwd;
fcn_DebugTools_checkInputsToFunctions(DirectoryExist_test, 'DoesDirectoryExist');

%% Structure Types
% 
%    _____ _                   _                       
%   / ____| |                 | |                      
%  | (___ | |_ _ __ _   _  ___| |_ _   _ _ __ ___  ___ 
%   \___ \| __| '__| | | |/ __| __| | | | '__/ _ \/ __|
%   ____) | |_| |  | |_| | (__| |_| |_| | | |  __/\__ \
%  |_____/ \__|_|   \__,_|\___|\__|\__,_|_|  \___||___/
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=PathLibraryTypes

%% TEST case: Define a test structure and compare
figNum = 20019;
fprintf(1,'Figure %.0f: TEST case: Define a test structure and compare\n', figNum);
template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
structure_to_test = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

%% TEST case: structure type (success since more fields)
figNum = 20020;
fprintf(1,'Figure %.0f: TEST case: structure type (success since more fields)\n', figNum);
template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
structure_to_test  = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{},'temp',{});
fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

%% TEST case: Define a test structure and compare to correct structure, out of order
figNum = 20021;
fprintf(1,'Figure %.0f: TEST case: Define a test structure and compare to correct structure, out of order\n', figNum);
template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
clear structure_to_test
structure_to_test = struct;
structure_to_test.id = 2;
structure_to_test.lalala = 2;
structure_to_test.primitive = 2;
structure_to_test.pointsY = 2;
structure_to_test.pointsX = 2;
structure_to_test.aabb = 2;
structure_to_test.primparams = 2;
structure_to_test.color = 2;

fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

%% Path Library Types
%   _____      _   _     _      _ _                       _______                    
%  |  __ \    | | | |   | |    (_) |                     |__   __|                   
%  | |__) |_ _| |_| |__ | |     _| |__  _ __ __ _ _ __ _   _| |_   _ _ __   ___  ___ 
%  |  ___/ _` | __| '_ \| |    | | '_ \| '__/ _` | '__| | | | | | | | '_ \ / _ \/ __|
%  | |  | (_| | |_| | | | |____| | |_) | | | (_| | |  | |_| | | |_| | |_) |  __/\__ \
%  |_|   \__,_|\__|_| |_|______|_|_.__/|_|  \__,_|_|   \__, |_|\__, | .__/ \___||___/
%                                                       __/ |   __/ | |              
%                                                      |___/   |___/|_|     
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=PathLibraryTypes
            

%% Station
%    _____ _        _   _             
%   / ____| |      | | (_)            
%  | (___ | |_ __ _| |_ _  ___  _ __  
%   \___ \| __/ _` | __| |/ _ \| '_ \ 
%   ____) | || (_| | |_| | (_) | | | |
%  |_____/ \__\__,_|\__|_|\___/|_| |_|
%                                     
                                    

%% TEST case: station type (success)
figNum = 20022;
fprintf(1,'Figure %.0f: TEST case: station type (success)\n', figNum);
station_test = 4;
fcn_DebugTools_checkInputsToFunctions(station_test, 'station');



%% Stations
% 
%    _____ _        _   _                 
%   / ____| |      | | (_)                
%  | (___ | |_ __ _| |_ _  ___  _ __  ___ 
%   \___ \| __/ _` | __| |/ _ \| '_ \/ __|
%   ____) | || (_| | |_| | (_) | | | \__ \
%  |_____/ \__\__,_|\__|_|\___/|_| |_|___/
%                                         
%                                         


%% TEST case: stations type (success)
figNum = 20023;
fprintf(1,'Figure %.0f: TEST case: stations type (success)\n', figNum);
station_test = [4; 2];
fcn_DebugTools_checkInputsToFunctions(station_test, 'stations');



%% Path
% 
%   _____      _   _     
%  |  __ \    | | | |    
%  | |__) |_ _| |_| |__  
%  |  ___/ _` | __| '_ \ 
%  | |  | (_| | |_| | | |
%  |_|   \__,_|\__|_| |_|
%                        
%                        


%% TEST case: path type (success)
figNum = 20024;
fprintf(1,'Figure %.0f: TEST case: path type (success)\n', figNum);
 
path_test = [4 1; 2 1];
fcn_DebugTools_checkInputsToFunctions(path_test, 'path');

%% path2or3D
% 
%               _   _     ___           ____  _____  
%              | | | |   |__ \         |___ \|  __ \ 
%   _ __   __ _| |_| |__    ) |___  _ __ __) | |  | |
%  | '_ \ / _` | __| '_ \  / // _ \| '__|__ <| |  | |
%  | |_) | (_| | |_| | | |/ /| (_) | |  ___) | |__| |
%  | .__/ \__,_|\__|_| |_|____\___/|_| |____/|_____/ 
%  | |                                               
%  |_|                                               

%% TEST case: path2or3D type (success)
figNum = 20025;
fprintf(1,'Figure %.0f: TEST case: path2or3D type (success)\n', figNum);
 
path_test = [4 1; 2 1];
fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');

path_test = [4 1 0; 2 1 4];
fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');


%% Elevated Path
%   ______ _                 _           _   _____      _   _     
%  |  ____| |               | |         | | |  __ \    | | | |    
%  | |__  | | _____   ____ _| |_ ___  __| | | |__) |_ _| |_| |__  
%  |  __| | |/ _ \ \ / / _` | __/ _ \/ _` | |  ___/ _` | __| '_ \ 
%  | |____| |  __/\ V / (_| | ||  __/ (_| | | |  | (_| | |_| | | |
%  |______|_|\___| \_/ \__,_|\__\___|\__,_| |_|   \__,_|\__|_| |_|
%                                                                 
%                                                                 
%% TEST case: elevated path type (success)
figNum = 20026;
fprintf(1,'Figure %.0f: TEST case: elevated path type (success)\n', figNum);
 
elevated_path_test = [4 1 0.1; 2 1 0.2];
fcn_DebugTools_checkInputsToFunctions(elevated_path_test, 'elevated_path');

%% Paths
% 
%   _____      _   _         
%  |  __ \    | | | |        
%  | |__) |_ _| |_| |__  ___ 
%  |  ___/ _` | __| '_ \/ __|
%  | |  | (_| | |_| | | \__ \
%  |_|   \__,_|\__|_| |_|___/
%                            
%                            


%% TEST case: paths type (success)
figNum = 20027;
fprintf(1,'Figure %.0f: TEST case: paths type (success)\n', figNum);
 
paths_test = [4 1; 2 1; 3 2];
fcn_DebugTools_checkInputsToFunctions(paths_test, 'paths');



%% Traversal
% 
%   _______                                 _ 
%  |__   __|                               | |
%     | |_ __ __ ___   _____ _ __ ___  __ _| |
%     | | '__/ _` \ \ / / _ \ '__/ __|/ _` | |
%     | | | | (_| |\ V /  __/ |  \__ \ (_| | |
%     |_|_|  \__,_| \_/ \___|_|  |___/\__,_|_|
%                                             
%                                             


%% TEST case: traversal type (success)
figNum = 20040;
fprintf(1,'Figure %.0f: TEST case: traversal type (success)\n', figNum);

% A made-up traversal: X, Y, Z and Station, each a column of the same
% length, Station increasing (no other library needed, D100)
test_traversal = fcn_INTERNAL_makeTraversal(3);
fcn_DebugTools_checkInputsToFunctions(test_traversal, 'traversal');



%% Traversals
% 
%   _______                                 _     
%  |__   __|                               | |    
%     | |_ __ __ ___   _____ _ __ ___  __ _| |___ 
%     | | '__/ _` \ \ / / _ \ '__/ __|/ _` | / __|
%     | | | | (_| |\ V /  __/ |  \__ \ (_| | \__ \
%     |_|_|  \__,_| \_/ \___|_|  |___/\__,_|_|___/
%                                                 
%                                                 

%% TEST case: traversals type (success)
figNum = 20041;
fprintf(1,'Figure %.0f: TEST case: traversals type (success)\n', figNum);

% Two made-up traversals of different lengths, in the field traversal
test_traversals = struct;
test_traversals.traversal{1} = fcn_INTERNAL_makeTraversal(3);
test_traversals.traversal{2} = fcn_INTERNAL_makeTraversal(5);
fcn_DebugTools_checkInputsToFunctions(test_traversals, 'traversals');




%% TEST case: a few of the fail conditions really stop with an error
figNum = 20028;
fprintf(1,'Figure %.0f: TEST case: a few of the fail conditions really stop with an error\n', figNum);
% (The full list is in "Fail conditions" below, which never runs.)
wrongCalls = {
    @() fcn_DebugTools_checkInputsToFunctions([4 1], 'dumb_text')                       % unknown type
    @() fcn_DebugTools_checkInputsToFunctions(-1, 'positive_')                          % negative
    @() fcn_DebugTools_checkInputsToFunctions([4 1 2; 3 0 2], '2column_of_numbers')     % 3 columns, not 2
    @() fcn_DebugTools_checkInputsToFunctions([4 1; 3 0], '2column_of_numbers', 3)      % 2 rows, not 3
    @() fcn_DebugTools_checkInputsToFunctions('noSuchFile_W027.m', 'DoesFileExist')     % no such file
    @() fcn_DebugTools_checkInputsToFunctions(4, '_of_chars')                           % a number, not text
    };
for ith_call = 1:numel(wrongCalls)
    errorMessage = fcn_INTERNAL_errorMessage(wrongCalls{ith_call});
    assert(~isempty(errorMessage), 'Wrong call %d should have stopped with an error', ith_call);
end

%% TEST case: RequiredLength, by position and by name, gives the same result
figNum = 20029;
fprintf(1,'Figure %.0f: TEST case: RequiredLength, by position and by name, gives the same result\n', figNum);
% Each row: a variable, a type, a row requirement. Each is called by
% position, as RequiredLength=..., as 'RequiredLength',... and with the
% name in other cases; all four must pass, or all four stop with the same
% message.
threeRows = [4 1; 3 9; 2 7];
requirementCases = {
    threeRows, '2column_of_numbers', 3        % passes: exactly 3 rows
    threeRows, '2column_of_numbers', 2        % stops: 3 rows, not 2
    threeRows, '2column_of_numbers', [2 3]    % passes: 2 rows or more
    threeRows, '2column_of_numbers', [4 5]    % stops: fewer than 4 rows
    threeRows, '2column_of_numbers', [5 4]    % passes: 5 rows or fewer
    threeRows, '2column_of_numbers', [2 1]    % stops: more than 2 rows
    [1; 2; 3], '1column_of_numbers', [3 3]    % passes: exactly 3 rows
    };
for ith_case = 1:size(requirementCases, 1)
    thisVariable = requirementCases{ith_case, 1};
    thisType = requirementCases{ith_case, 2};
    thisLength = requirementCases{ith_case, 3};
    byPosition = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, thisType, thisLength));
    byName = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, thisType, RequiredLength=thisLength));
    byPair = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, thisType, 'RequiredLength', thisLength));
    byOtherCase = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, thisType, 'requiredlength', thisLength));
    assert(isequal(byPosition, byName, byPair, byOtherCase), 'RequiredLength case %d: the forms differ', ith_case);
    assert(isempty(byPosition) == ismember(ith_case, [1 3 5 7]), 'RequiredLength case %d: wrong outcome', ith_case);
end

%% TEST case: LikeStructure, by position and by name, gives the same result
figNum = 20030;
fprintf(1,'Figure %.0f: TEST case: LikeStructure, by position and by name, gives the same result\n', figNum);
templateStructure = struct('id', [], 'color', []);
goodStructure = struct('id', 1, 'color', 'red', 'size', 3);   % has the template's fields
badStructure = struct('id', 1, 'size', 3);                    % no color field
for structureCell = {goodStructure, badStructure}
    thisStructure = structureCell{1};
    byPosition = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisStructure, 'likestructure', templateStructure));
    byName = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisStructure, 'likestructure', LikeStructure=templateStructure));
    byPair = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisStructure, 'likestructure', 'LikeStructure', templateStructure));
    assert(isequal(byPosition, byName, byPair));
end
assert(isempty(fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(goodStructure, 'likestructure', LikeStructure=templateStructure))));
assert(~isempty(fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(badStructure, 'likestructure', LikeStructure=templateStructure))));

% An EMPTY structure array is a real template too (as in TEST 20019), by
% position and by name
emptyTemplate = struct('id', {}, 'color', {});
fcn_DebugTools_checkInputsToFunctions(goodStructure, 'likestructure', emptyTemplate);
fcn_DebugTools_checkInputsToFunctions(goodStructure, 'likestructure', LikeStructure=emptyTemplate);
assert(~isempty(fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(badStructure, 'likestructure', LikeStructure=emptyTemplate))));

%% TEST case: FigNum, by position and by name, gives the same result
figNum = 20031;
fprintf(1,'Figure %.0f: TEST case: FigNum, by position and by name, gives the same result\n', figNum);
threeRows = [4 1; 3 9; 2 7];
for figNumCell = {[], -1, 5}
    thisFigNum = figNumCell{1};
    for variableCell = {threeRows, [4 1 2]}
        thisVariable = variableCell{1};
        byPosition = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, '2column_of_numbers', [], thisFigNum));
        byName = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, '2column_of_numbers', FigNum=thisFigNum));
        byPair = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(thisVariable, '2column_of_numbers', 'fignum', thisFigNum));
        assert(isequal(byPosition, byName, byPair));
    end
end
% Nothing is plotted
assert(~any(get(groot, 'Children') == 5));

%% TEST case: wrong ways to give the optional inputs stop with an error
figNum = 20032;
fprintf(1,'Figure %.0f: TEST case: wrong ways to give the optional inputs stop with an error\n', figNum);
threeRows = [4 1; 3 9; 2 7];
templateStructure = struct('id', [], 'color', []);
wrongCalls = {
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', 3, RequiredLength=3),  'DebugTools:checkInputsToFunctions:bothForms'          % 3rd input twice
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', RequiredLength=3, LikeStructure=templateStructure), 'DebugTools:checkInputsToFunctions:bothForms'  % both names
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', [], 5, FigNum=5),     'DebugTools:checkInputsToFunctions:bothForms'          % FigNum twice
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', LikeStructure=templateStructure), 'DebugTools:checkInputsToFunctions:likeStructureType'  % template with another type
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', RequiredLenght=3),    'DebugTools:checkInputsToFunctions:textThirdInput'     % misspelled name: MATLAB passes it as the 3rd input
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', 'RequiredLength'),   'DebugTools:checkInputsToFunctions:textThirdInput'     % a name with no value
    @() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', 3, [], 7),          ''                                                     % too many inputs (MATLAB's own error)
    };
for ith_call = 1:size(wrongCalls, 1)
    try
        wrongCalls{ith_call, 1}();
        error('Wrong call %d did not stop', ith_call);
    catch thisError
        fprintf(1,'  stopped with: %s\n', strtok(thisError.message, newline));
        assert(~startsWith(thisError.message, 'Wrong call'), thisError.message);
        if ~isempty(wrongCalls{ith_call, 2})
            assert(strcmp(thisError.identifier, wrongCalls{ith_call, 2}), 'Wrong call %d gave %s', ith_call, thisError.identifier);
        end
    end
end

%% TEST case: the first two inputs are always taken by position (D086)
figNum = 20033;
fprintf(1,'Figure %.0f: TEST case: the first two inputs are always taken by position\n', figNum);
% Text that is the start of an option name is still the variable or the
% type, never an option: the first two inputs are required
oneLetter = 'F';                                     % the start of FigNum
fcn_DebugTools_checkInputsToFunctions(oneLetter, '_of_chars');
optionLikeText = 'RequiredLength';
fcn_DebugTools_checkInputsToFunctions(optionLikeText, '_of_chars');
templateStructure = struct('id', [], 'color', []);
myStructure = struct('id', 1, 'color', 'red');
fcn_DebugTools_checkInputsToFunctions(myStructure, 'likestructure', templateStructure);  % 'likestructure' is also the name LikeStructure
% So a call with no inputs stops; the list needs an output and ([], '')
try
    fcn_DebugTools_checkInputsToFunctions;
    error('The call with no inputs did not stop');
catch thisError
    assert(strcmp(thisError.identifier, 'MATLAB:minrhs'), thisError.message);
end

%% TEST case: an error names the caller's variable and points at the caller
figNum = 20034;
fprintf(1,'Figure %.0f: TEST case: an error names the caller''s variable and points at the caller\n', figNum);
thisError = fcn_INTERNAL_checkFromHere([4 1 2; 3 0 2]);
assert(contains(thisError.message, 'myPoints'), thisError.message);            % the variable name in fcn_INTERNAL_checkFromHere
assert(contains(thisError.stack(1).name, 'fcn_INTERNAL_checkFromHere'), thisError.stack(1).name);

%% TEST case: replay of results recorded from the copy before 2026-12-08
figNum = 20035;
fprintf(1,'Figure %.0f: TEST case: replay of results recorded from the copy before 2026-12-08\n', figNum);
% W026 C and W044 changed how the inputs and the type text are read. Each
% row: a type, a 3rd input, and for each sample variable (in the order of
% fcn_INTERNAL_replayVariables) '1' if the copy before 2026-12-08 passed
% it and '0' if it stopped with an error. Recorded by
% Project_DebugTools\scratch\claudeRun_makeReplayTableW026C.m. Some rows keep
% odd old results on purpose (types with typos, such as '1columns_of_numbers',
% check fewer things): the replay proves nothing changed, not that the
% old results are right.
replayTable = {
    '1column_of_numbers', [], '1100000011100000'
    '1column_of_numbers', 3, '1000000011100000'
    '1column_of_numbers', [2 3], '1000000011100000'
    '2column_of_numbers', [], '0011100000000000'
    '2column_of_numbers', 3, '0001000000000000'
    '2column_of_numbers', [2 3], '0001100000000000'
    '2or3column_of_numbers', [], '0011110000000000'
    '2or3column_of_numbers', 3, '0001010000000000'
    '2or3column_of_numbers', [2 3], '0001110000000000'
    '2orMorecolumn_of_numbers', [], '0011111000000000'
    '2orMorecolumn_of_numbers', 3, '0001010000000000'
    '2orMorecolumn_of_numbers', [2 3], '0001111000000000'
    'positive_1column_of_integers', [], '1100000001000000'
    'positive_1column_of_integers', 3, '1000000001000000'
    'positive_1column_of_integers', [2 3], '1000000001000000'
    'strictlypositive_1column_of_numbers', [], '1100000000100000'
    'strictlypositive_1column_of_numbers', 3, '1000000000100000'
    'strictlypositive_1column_of_numbers', [2 3], '1000000000100000'
    '1column_of_mixed', [], '1100000111100000'
    '1column_of_mixed', 3, '1000000111100000'
    '1column_of_mixed', [2 3], '1000000111100000'
    'squarematrix_', [], '0100110000001011'
    'squarematrix_', 3, '0000010000000000'
    'squarematrix_', [2 3], '0000110000000000'
    '_of_chars', [], '0000000000010100'
    '_of_chars', 3, '0000000000000000'
    '_of_chars', [2 3], '0000000000000000'
    '_of_strings', [], '0000000000001000'
    '_of_strings', 3, '0000000000000000'
    '_of_strings', [2 3], '0000000000000000'
    '_of_char_strings', [], '0000000000011100'
    '_of_char_strings', 3, '0000000000000000'
    '_of_char_strings', [2 3], '0000000000000000'
    'DoesDirectoryExist', [], '0000000000000100'
    'DoesDirectoryExist', 3, '0000000000000000'
    'DoesDirectoryExist', [2 3], '0000000000000000'
    'station', [], '1100000011100000'
    'station', 3, '1000000011100000'
    'station', [2 3], '1000000011100000'
    'stations', [], '1000000011100000'
    'stations', 3, '1000000011100000'
    'stations', [2 3], '1000000011100000'
    'path', [], '0001100000000000'
    'path', 3, '0001100000000000'
    'path', [2 3], '0001100000000000'
    'paths', [], '0001000000000000'
    'paths', 3, '0001000000000000'
    'paths', [2 3], '0001000000000000'
    'elevated_path', [], '0000010000000000'
    'elevated_path', 3, '0000010000000000'
    'elevated_path', [2 3], '0000010000000000'
    'path2or3D', [], '0001110000000000'
    'path2or3D', 3, '0001110000000000'
    'path2or3D', [2 3], '0001110000000000'
    '12column_of_numbers', [], '0011100000000000'
    '12column_of_numbers', 3, '0001000000000000'
    '12column_of_numbers', [2 3], '0001100000000000'
    '1columns_of_numbers', [], '1111111111100001'
    '1columns_of_numbers', 3, '1001010111100000'
    '1columns_of_numbers', [2 3], '1001111111100000'
    'positive_2ormorecolumn_of_numbers', [], '1111111101100001'
    'positive_2ormorecolumn_of_numbers', 3, '1001010101100000'
    'positive_2ormorecolumn_of_numbers', [2 3], '1001111101100000'
    'nonzero_1columns_of_integers', [], '1111111011010101'
    'nonzero_1columns_of_integers', 3, '1001010011000000'
    'nonzero_1columns_of_integers', [2 3], '1001111011000000'
    };
replayVariables = fcn_INTERNAL_replayVariables;
nMismatch = 0;
for ith_row = 1:size(replayTable, 1)
    for ith_variable = 1:size(replayVariables, 1)
        replayValue = replayVariables{ith_variable, 2};
        try
            evalc('fcn_DebugTools_checkInputsToFunctions(replayValue, replayTable{ith_row, 1}, replayTable{ith_row, 2})');
            outcome = '1';
        catch
            outcome = '0';
        end
        if outcome ~= replayTable{ith_row, 3}(ith_variable)
            nMismatch = nMismatch + 1;
            fprintf(1,'  MISMATCH: type %s, 3rd input %s, variable %s: now %s, before %s\n', replayTable{ith_row, 1}, ...
                mat2str(replayTable{ith_row, 2}), replayVariables{ith_variable, 1}, outcome, replayTable{ith_row, 3}(ith_variable));
        end
    end
end
fprintf(1,'  %d rows x %d variables replayed, %d mismatches\n', size(replayTable, 1), size(replayVariables, 1), nMismatch);
assert(nMismatch == 0);

%% TEST case: an input passed as a value is called "the given input"
figNum = 20036;
fprintf(1,'Figure %.0f: TEST case: an input passed as a value is called "the given input" (W043)\n', figNum);
% MATLAB gives no name for a value or an expression (inputname is ''), so
% the messages read "The  input must ..." with the name missing
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions([4 1 2; 3 0 2], '2column_of_numbers'));
assert(contains(errorMessage, 'The given input must'), 'A value with no name must be called "the given input"');
assert(~contains(errorMessage, 'The  input'), 'No message may leave the name blank');
% A variable passed by name is still named
threeColumns = [4 1 2; 3 0 2];
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(threeColumns, '2column_of_numbers'));
assert(contains(errorMessage, 'The threeColumns input must'), 'A named variable must be named in the message');

%% TEST case: the NaN error names the row and the type text that allows NaN
figNum = 20037;
fprintf(1,'Figure %.0f: TEST case: the NaN error names the row and the _of_mixed type (W048)\n', figNum);
% NaN is common in IVSG data (path separators, "no value" cells), so the
% message must say what to use instead of failing silently on valid data
withNaN = [1; NaN; 3];
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(withNaN, '1column_of_numbers'));
assert(contains(errorMessage, 'The withNaN input must have no NaN values'), 'The NaN message must still start the same way');
assert(contains(errorMessage, 'row 2 holds one'), 'The NaN message must name the first row holding a NaN');
assert(contains(errorMessage, '''1column_of_mixed'''), 'The NaN message must name the _of_mixed type text');
% A prefix is kept: positive_2column_of_numbers -> positive_2column_of_mixed
pathWithGap = [0 0; 1 1; NaN NaN; 2 2];
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(pathWithGap, 'positive_2column_of_numbers'));
assert(contains(errorMessage, 'row 3 holds one'), 'The row must be found in a 2-column input');
assert(contains(errorMessage, '''positive_2column_of_mixed'''), 'The suggested type must keep the positive_ prefix');
% A Path library alias names the column type it stands for
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(pathWithGap, 'path'));
assert(contains(errorMessage, '''2column_of_mixed'''), 'The ''path'' type must suggest 2column_of_mixed');
% The suggested text really passes, and the check itself is unchanged
fcn_DebugTools_checkInputsToFunctions(withNaN, '1column_of_mixed');
fcn_DebugTools_checkInputsToFunctions(pathWithGap, 'positive_2column_of_mixed');

%% TEST case: the README's list of types matches the function's own list
figNum = 20038;
fprintf(1,'Figure %.0f: TEST case: the README lists every type the function lists (Q124)\n', figNum);
% The function is the source of the list; the README holds a copy for
% students. This guards the copy: it had drifted (5 types missing, one
% wrong description, found 2026-12-10).
readmeFile = fullfile(fileparts(fileparts(which('fcn_DebugTools_checkInputsToFunctions'))), 'README.md');
if ~isfile(readmeFile)
    fprintf(1,'  skipped: no README.md beside the Functions folder\n');
else
    readmeText = fileread(readmeFile);
    allowableInputs = fcn_DebugTools_checkInputsToFunctions([], '');
    nMissing = 0;
    for ith_type = 1:length(allowableInputs)
        if ~contains(readmeText, ['"' allowableInputs(ith_type).name '"']) || ...
                ~contains(readmeText, allowableInputs(ith_type).description)
            nMissing = nMissing + 1;
            fprintf(1,'  NOT IN README (name or description): %s\n', allowableInputs(ith_type).name);
        end
    end
    fprintf(1,'  %d types listed by the function, %d missing from the README\n', length(allowableInputs), nMissing);
    assert(nMissing == 0, 'The README''s list of types must match the function''s list');
end

%% TEST case: a type text with a part no rule reads gives a warning, once
figNum = 20039;
fprintf(1,'Figure %.0f: TEST case: an unknown part of a type text warns, once (W045)\n', figNum);
% A misspelled part is ignored, so it checks less than it seems to (the
% "s" in '1columns_of_numbers' means no column count is checked). The
% function remembers which texts it has examined; clearing it resets that.
clear('fcn_DebugTools_checkInputsToFunctions');
warnID = 'DebugTools:checkInputsToFunctions:unknownTypePart';
typoCases = {
    '1columns_of_numbers',               [1; 2; 3], 's'
    'nonzero_1columns_of_integers',      2,         'nonzero_s'
    'positive_2ormorecolumn_of_numbers', [1 2; 3 4], '2ormorecolumn'
    };
for ith_case = 1:size(typoCases, 1)
    typeText = typoCases{ith_case, 1};
    typoValue = typoCases{ith_case, 2};
    lastwarn('');
    evalc('fcn_DebugTools_checkInputsToFunctions(typoValue, typeText)');
    [warnMessage, warnIdentifier] = lastwarn;
    assert(strcmp(warnIdentifier, warnID), 'The text %s must warn', typeText);
    assert(contains(warnMessage, ['''' typoCases{ith_case, 3} '''']), 'The warning must name the unknown part of %s', typeText);
    fprintf(1,'  warned: %s\n', warnMessage);
    % The same text again: no second warning
    lastwarn('');
    evalc('fcn_DebugTools_checkInputsToFunctions(typoValue, typeText)');
    [~, warnIdentifier] = lastwarn;
    assert(~strcmp(warnIdentifier, warnID), 'The text %s must warn only once', typeText);
end
% Fast mode never warns
clear('fcn_DebugTools_checkInputsToFunctions');
lastwarn('');
evalc('fcn_DebugTools_checkInputsToFunctions([1; 2; 3], ''1columns_of_numbers'', [], -1)');
[~, warnIdentifier] = lastwarn;
assert(~strcmp(warnIdentifier, warnID), 'Fast mode must not warn');
% No listed type warns
allowableInputs = fcn_DebugTools_checkInputsToFunctions([], '');
for ith_type = 1:length(allowableInputs)
    typeText = allowableInputs(ith_type).name;
    if contains(typeText, '...') || contains(typeText, '(DEPRECATED)')
        continue % a pattern description, not a type text
    end
    lastwarn('');
    try
        evalc('fcn_DebugTools_checkInputsToFunctions([1 2 3], typeText)'); % the value may fail the check: only the warning matters
    catch
    end
    [~, warnIdentifier] = lastwarn;
    assert(~strcmp(warnIdentifier, warnID), 'The listed type %s must not warn', typeText);
end
% The check itself is unchanged: the typo text still lets a wrong value through
fcn_DebugTools_checkInputsToFunctions([1 2; 3 4], '1columns_of_numbers');

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', [], []);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% Fast mode skips the checks of the function's own inputs; the variable is
% still checked
fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', [], -1);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of normal mode and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
Niterations = 50;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', [], []);
end
slowMethod = toc;
tic;
for ith_test = 1:Niterations
    fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', [], -1);
end
fastMethod = toc;
fprintf(1,'Average time per call (ms): normal %.3f, fast mode %.3f\n', ...
    slowMethod*1000/Niterations, fastMethod*1000/Niterations);

%% Fast mode given by name - NO FIGURE, FAST MODE
figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1 given by name\n',figNum);
% The same as 80002, with the Name=Value form; the variable is still checked
fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', FigNum=-1);
fcn_DebugTools_checkInputsToFunctions([4 1; 3 0; 2 5], '2column_of_numbers', RequiredLength=3, FigNum=-1);
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions([4 1 2], '2column_of_numbers', FigNum=-1));
assert(~isempty(errorMessage));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

%% BUG 90001: B019, the 3rd input was ignored when a 4th was given (fixed 2026-12-08)
figNum = 90001;
fprintf(1,'Figure %.0f: BUG case: B019, the 3rd input is used when a 4th is given\n', figNum);
% Before 2026-12-08 only 3-input calls used the 3rd input, so the row check
% below was skipped and 'likestructure' stopped with "A structure type is
% expected". No caller in any IVSG repo gave 4 inputs.
threeRows = [4 1; 3 9; 2 7];
errorMessage = fcn_INTERNAL_errorMessage(@() fcn_DebugTools_checkInputsToFunctions(threeRows, '2column_of_numbers', 5, []));
assert(~isempty(errorMessage), 'B019: the row check was skipped');
templateStructure = struct('id', [], 'color', []);
myStructure = struct('id', 1, 'color', 'red');
fcn_DebugTools_checkInputsToFunctions(myStructure, 'likestructure', templateStructure, []);

%% Fail conditions
if 1==0
    %% Bad string
     
    column_of_numbers_test = [4 1];
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'dumb_text');

    %% positive_
    %
    %                  _ _   _
    %                 (_) | (_)
    %  _ __   ___  ___ _| |_ ___   _____
    % | '_ \ / _ \/ __| | __| \ \ / / _ \
    % | |_) | (_) \__ \ | |_| |\ V /  __/
    % | .__/ \___/|___/_|\__|_| \_/ \___|
    % | |                             ______
    % |_|                            |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=positive_

    %% Test the positive_ type (fail)
    column_of_numbers_test = -1;
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'positive_');

    %% strictlypositive_
    %      _        _      _   _                       _ _   _
    %     | |      (_)    | | | |                     (_) | (_)
    %  ___| |_ _ __ _  ___| |_| |_   _ _ __   ___  ___ _| |_ ___   _____
    % / __| __| '__| |/ __| __| | | | | '_ \ / _ \/ __| | __| \ \ / / _ \
    % \__ \ |_| |  | | (__| |_| | |_| | |_) | (_) \__ \ | |_| |\ V /  __/
    % |___/\__|_|  |_|\___|\__|_|\__, | .__/ \___/|___/_|\__|_| \_/ \___|
    %                             __/ | |                             ______
    %                            |___/|_|                            |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=strictlypositive_

    %% Test the strictlypositive_ type (fail)
    column_of_numbers_test = -1;
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'strictlypositive_');

    %% Test the strictlypositive_ type (fail)
    column_of_numbers_test = 0;
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, 'strictlypositive_');

    %% squarematrix_
    %                                                 _        _
    %                                                | |      (_)
    %  ___  __ _ _   _  __ _ _ __ ___ _ __ ___   __ _| |_ _ __ ___  __
    % / __|/ _` | | | |/ _` | '__/ _ \ '_ ` _ \ / _` | __| '__| \ \/ /
    % \__ \ (_| | |_| | (_| | | |  __/ | | | | | (_| | |_| |  | |>  <
    % |___/\__, |\__,_|\__,_|_|  \___|_| |_| |_|\__,_|\__|_|  |_/_/\_\
    %         | |
    %         |_|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=squarematrix&x=none&v=3&h=4&w=80&we=false

    %% Test the squarematrix_ type (fail)
    squarematrix_test = [4 5];
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_');

    %% Test the squarematrix_ type (fail)
    squarematrix_test = [4 1; 3 2; 2 2];
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_');

    %% Test the squarematrix_ type (fail)
    squarematrix_test = [4 0 0; 1 3 0];
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_',3);

    %% Test the squarematrix_ type used with others (pass)
    squarematrix_test = [4 0 0; 1 3 0; 3 4 5];
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_2or3column_of_integers');

    %% Test the squarematrix_ type used with others (fail)
    squarematrix_test = [4 0 0; 1 3 0; 3 4 5.2];
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_2or3column_of_integers');
   
    %% Test the squarematrix_ type used with others (fail)
    squarematrix_test = eye(1);
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_2or3column_of_integers');

    %% Test the squarematrix_ type used with others (fail)
    squarematrix_test = eye(4);
    fcn_DebugTools_checkInputsToFunctions(squarematrix_test, 'squarematrix_2or3column_of_integers');

    %% 1column_of_numbers
    %
    %   __           _                               __                       _
    %  /_ |         | |                             / _|                     | |
    %   | | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %   | |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %   | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %   |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %                                     ______   ______
    %                                    |______| |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
    
    
    %% Test the column_of_numbers type (FAILURE because 1 x 2)
     
    column_of_numbers_test = [4 1];
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers');
    
    %% Test the column_of_numbers type (FAILURE because 3 long, not 2)
     
    column_of_numbers_test = [4; 3; 2];
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers',2);
    
    %% Test the column_of_numbers type (FAILURE because NaN)
     
    column_of_numbers_test = [4; nan; 2];
    fcn_DebugTools_checkInputsToFunctions(column_of_numbers_test, '1column_of_numbers',3);
    
    
    %% positive_column_of_numbers
    %
    %                   _ _   _            __           _                               __                       _
    %                  (_) | (_)          /_ |         | |                             / _|                     | |
    %   _ __   ___  ___ _| |_ ___   _____  | | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %  | '_ \ / _ \/ __| | __| \ \ / / _ \ | |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %  | |_) | (_) \__ \ | |_| |\ V /  __/ | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %  | .__/ \___/|___/_|\__|_| \_/ \___| |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %  | |                             ______                                ______   ______
    %  |_|                            |______|                              |______| |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
    
    %% Test the positive_column_of_numbers type (FAILURE because 1 x 2)
     
    positive_column_of_numbers_test = [4 1];
    fcn_DebugTools_checkInputsToFunctions(positive_column_of_numbers_test, 'positive_1column_of_numbers');
    
    %% Test the positive_column_of_numbers type (FAILURE because 3 long, not 2)
     
    positive_column_of_numbers_test = [4; 3; 2];
    fcn_DebugTools_checkInputsToFunctions(positive_column_of_numbers_test, 'positive_1column_of_numbers',2);
    
    %% Test the positive_column_of_numbers type (FAILURE because NaN)
     
    positive_column_of_numbers_test = [4; nan; 2];
    fcn_DebugTools_checkInputsToFunctions(positive_column_of_numbers_test, 'positive_1column_of_numbers',3);

    %% Test the positive_column_of_numbers type (FAILURE because negative value)
     
    positive_column_of_numbers_test = [4; -1; 2];
    fcn_DebugTools_checkInputsToFunctions(positive_column_of_numbers_test, 'positive_1column_of_numbers',3);

    %% Test the positive_column_of_numbers type (FAILURE because zero value)
     
    positive_column_of_numbers_test = [4; 1; 0];
    fcn_DebugTools_checkInputsToFunctions(positive_column_of_numbers_test, 'positive_1column_of_numbers',3);


    %% 2column_of_numbers
    %
    %   ___           _                               __                       _
    %  |__ \         | |                             / _|                     | |
    %     ) |___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %    / // __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %   / /| (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %  |____\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %                                      ______   ______
    %                                     |______| |______|
    %
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
    
    %% Test the column_of_numbers type (FAILURE because 1 x 1)
     
    Twocolumn_of_numbers_test = 4;
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers');
    
    %% Test the column_of_numbers type (FAILURE because 3 long, not 2)
     
    Twocolumn_of_numbers_test = [4 1; 3 1; 2 2];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',2);
        
    %% Test the column_of_numbers type (FAILURE because 4 columns)
     
    Twocolumn_of_numbers_test = [4 1 1 4];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers');
       
    %% Test the column_of_numbers type (FAILURE because NaN)
     
    Twocolumn_of_numbers_test = [4 1; nan 1; 2 0];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',3);
    
    
    %% Minimum length is 4 or greater
     
    Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[4 5]);
    
    %% Maximum length is 2 or less
     
    Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[2 1]);
    
    %% Maximum length is 2
     
    Twocolumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_numbers_test, '2column_of_numbers',[2 2]);
    
    %% 2or3column_of_numbers
    %
    %   ___           ____            _                               __                       _
    %  |__ \         |___ \          | |                             / _|                     | |
    %     ) |___  _ __ __) | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %    / // _ \| '__|__ < / __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %   / /| (_) | |  ___) | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %  |____\___/|_| |____/ \___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %                                                      ______   ______
    %                                                     |______| |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
    
    

    %% Test the column_of_numbers type (FAILURE because 1 x 1)
     
    TwoOrThreeColumn_of_numbers_test = 4;
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

    %% Test the column_of_numbers type (FAILURE because 1 x 4)
     
    TwoOrThreeColumn_of_numbers_test = [4 1 1 1];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers');

    %% Test the column_of_numbers type (FAILURE because 3 long, not 2)
     
    TwoOrThreeColumn_of_numbers_test = [4 1; 3 1; 2 2];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',2);
       
    %% Test the column_of_numbers type (FAILURE because NaN)
     
    TwoOrThreeColumn_of_numbers_test = [4 1; nan 1; 2 0];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',3);
    
    
    %% Minimum length is 4 or greater
     
    TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[4 5]);
    
    %% Maximum length is 2 or less
     
    TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[2 1]);
    
    %% Maximum length is 2
     
    TwoOrThreeColumn_of_numbers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(TwoOrThreeColumn_of_numbers_test, '2or3column_of_numbers',[2 2]);


    %% 2or3column_of_numbers
    %   _   _            __  __           _                               __                       _
    %  | \ | |          |  \/  |         | |                             / _|                     | |
    %  |  \| | ___  _ __| \  / | ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %  | . ` |/ _ \| '__| |\/| |/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %  | |\  | (_) | |  | |  | | (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %  |_| \_|\___/|_|  |_|  |_|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %                                                          ______   ______
    %                                                         |______| |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=NorMcolumn_of_numbers
    %% Test the N to M column_of_numbers type (fail as only 1 column)
     
    NorMColumn_of_numbers_test = 4;
    fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2or4column_of_numbers');

    %% Test the N to M column_of_numbers type (fail as has 5 columns)
     
    NorMColumn_of_numbers_test = [4 4 2 5 1];    
    fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2or4column_of_numbers');


    %% NorMorecolumn_of_numbers
    %
    %  _   _            __  __                          _                               __                       _
    % | \ | |          |  \/  |                        | |                             / _|                     | |
    % |  \| | ___  _ __| \  / | ___  _ __ ___  ___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    % | . ` |/ _ \| '__| |\/| |/ _ \| '__/ _ \/ __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    % | |\  | (_) | |  | |  | | (_) | | |  __/ (_| (_) | | |_| | | | | | | | | || (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    % |_| \_|\___/|_|  |_|  |_|\___/|_|  \___|\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %                                                                        ______   ______
    %                                                                       |______| |______|
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=NorMorecolumn_of_numbers

    %% Test the N or more column_of_numbers type (fail as only 1 column)     
    NorMColumn_of_numbers_test = 4;
    fcn_DebugTools_checkInputsToFunctions(NorMColumn_of_numbers_test, '2orMorecolumn_of_numbers');

    %% 2column_of_integers
    %
    %
    %   ___           _                               __ _       _
    %  |__ \         | |                             / _(_)     | |
    %     ) |___ ___ | |_   _ _ __ ___  _ __    ___ | |_ _ _ __ | |_ ___  __ _  ___ _ __ ___
    %    / // __/ _ \| | | | | '_ ` _ \| '_ \  / _ \|  _| | '_ \| __/ _ \/ _` |/ _ \ '__/ __|
    %   / /| (_| (_) | | |_| | | | | | | | | || (_) | | | | | | | ||  __/ (_| |  __/ |  \__ \
    %  |____\___\___/|_|\__,_|_| |_| |_|_| |_| \___/|_| |_|_| |_|\__\___|\__, |\___|_|  |___/
    %                                      ______   ______                __/ |
    %                                     |______| |______|              |___/
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
    %% Test the 2column_of_integers type (FAILURE because not integers)
     
    Twocolumn_of_integers_test = [4 3.2];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers');
    
    %% Test the 2column_of_integers type (FAILURE because 1 x 1)
     
    Twocolumn_of_integers_test = 4;
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers');
    
    %% Test the 2column_of_integers type (FAILURE because 3 long, not 2)
     
    Twocolumn_of_integers_test = [4 1; 3 1; 2 2];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',2);
       
    %% Test the 2column_of_integers type (FAILURE because NaN)
     
    Twocolumn_of_integers_test = [4 1; nan 1; 2 0];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',3);
    
    
    %% Minimum length is 4 or greater
     
    Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[4 5]);
    
    %% Maximum length is 2 or less
     
    Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[2 1]);
    
    %% Maximum length is 2
     
    Twocolumn_of_integers_test = [4 1; 3 9; 2 7];
    fcn_DebugTools_checkInputsToFunctions(Twocolumn_of_integers_test, '2column_of_integers',[2 2]);

    %% Numbers Types
    %
    %             __                       _
    %            / _|                     | |
    %       ___ | |_ _ __  _   _ _ __ ___ | |__   ___ _ __ ___
    %      / _ \|  _| '_ \| | | | '_ ` _ \| '_ \ / _ \ '__/ __|
    %     | (_) | | | | | | |_| | | | | | | |_) |  __/ |  \__ \
    %      \___/|_| |_| |_|\__,_|_| |_| |_|_.__/ \___|_|  |___/
    %  ______   ______
    % |______| |______|
    %
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=_of_numbers

    %% Basic numbers test (fail - not a number)
    Numbers_test = 'a';
    fcn_DebugTools_checkInputsToFunctions(Numbers_test, '_of_numbers');


    %% Char Types
    %    _____ _
    %   / ____| |
    %  | |    | |__   __ _ _ __ ___
    %  | |    | '_ \ / _` | '__/ __|
    %  | |____| | | | (_| | |  \__ \
    %   \_____|_| |_|\__,_|_|  |___/
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Chars

    %% Basic character test (fail - not character)
     
    Chars_test = 1;
    fcn_DebugTools_checkInputsToFunctions(Chars_test, '_of_chars');

    %% Basic character test (fail - not character)
     
    Chars_test = "abcdefg";
    fcn_DebugTools_checkInputsToFunctions(Chars_test, '_of_chars');


    %% String Types
    %    _____ _        _
    %   / ____| |      (_)
    %  | (___ | |_ _ __ _ _ __   __ _ ___
    %   \___ \| __| '__| | '_ \ / _` / __|
    %   ____) | |_| |  | | | | | (_| \__ \
    %  |_____/ \__|_|  |_|_| |_|\__, |___/
    %                            __/ |
    %                           |___/
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Strings

    %% Basic string test (pass)
     
    String_test = "abcdefg";
    fcn_DebugTools_checkInputsToFunctions(String_test, '_of_strings');

    %% Basic string test (fail - not a string)
    String_test = 'abcdefg';
    fcn_DebugTools_checkInputsToFunctions(String_test, '_of_strings');


    %% Char_String Types
    %   _____   _                                _____   _            _
    %  / ____| | |                              / ____| | |          (_)
    % | |      | |__     __ _   _ __           | (___   | |_   _ __   _   _ __     __ _   ___
    % | |      | '_ \   / _` | | '__|           \___ \  | __| | '__| | | | '_ \   / _` | / __|
    % | |____  | | | | | (_| | | |              ____) | | |_  | |    | | | | | | | (_| | \__ \
    %  \_____| |_| |_|  \__,_| |_|             |_____/   \__| |_|    |_| |_| |_|  \__, | |___/
    %                                  ______                                      __/ |
    %                                 |______|                                    |___/
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=Char_Strings&x=none&v=3&h=0&w=80&we=false

    %% Basic char_string test (fail - not a string)
    char_string_test = 1;
    fcn_DebugTools_checkInputsToFunctions(char_string_test, '_of_char_strings');



    %% DoesFileExist
    %
    %   ______ _ _      ______      _     _
    %  |  ____(_) |    |  ____|    (_)   | |
    %  | |__   _| | ___| |__  __  ___ ___| |_
    %  |  __| | | |/ _ \  __| \ \/ / / __| __|
    %  | |    | | |  __/ |____ >  <| \__ \ |_
    %  |_|    |_|_|\___|______/_/\_\_|___/\__|
    %
    %
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=FileExist

    % Basic string test
    FileExist_test = 'junkjunkjunk.m';
    fcn_DebugTools_checkInputsToFunctions(FileExist_test, 'DoesFileExist');

    %% DoesDirectoryExist
    %
    %   _____  _               _                   ______      _     _
    %  |  __ \(_)             | |                 |  ____|    (_)   | |
    %  | |  | |_ _ __ ___  ___| |_ ___  _ __ _   _| |__  __  ___ ___| |_
    %  | |  | | | '__/ _ \/ __| __/ _ \| '__| | | |  __| \ \/ / / __| __|
    %  | |__| | | | |  __/ (__| || (_) | |  | |_| | |____ >  <| \__ \ |_
    %  |_____/|_|_|  \___|\___|\__\___/|_|   \__, |______/_/\_\_|___/\__|
    %                                         __/ |
    %                                        |___/
    %
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=FileExist

    % Basic string test
    DirectoryExist_test = 'junkjunkjunk';
    fcn_DebugTools_checkInputsToFunctions(DirectoryExist_test, 'DoesDirectoryExist');
    
    %% Station
    %    _____ _        _   _
    %   / ____| |      | | (_)
    %  | (___ | |_ __ _| |_ _  ___  _ __
    %   \___ \| __/ _` | __| |/ _ \| '_ \
    %   ____) | || (_| | |_| | (_) | | | |
    %  |_____/ \__\__,_|\__|_|\___/|_| |_|
    %
    
    
    %% Test the station type (success)
     
    station_test = 4;
    fcn_DebugTools_checkInputsToFunctions(station_test, 'station');
    
    
    %% Test the station type (fail since non-numeric)
     
    station_test = 'junk';
    fcn_DebugTools_checkInputsToFunctions(station_test, 'station');
    
    
    %% Test the station type (fail since not 1 column)
     
    station_test = [4 0];
    fcn_DebugTools_checkInputsToFunctions(station_test, 'station');
    
    %% Stations
    %
    %    _____ _        _   _
    %   / ____| |      | | (_)
    %  | (___ | |_ __ _| |_ _  ___  _ __  ___
    %   \___ \| __/ _` | __| |/ _ \| '_ \/ __|
    %   ____) | || (_| | |_| | (_) | | | \__ \
    %  |_____/ \__\__,_|\__|_|\___/|_| |_|___/
    %
    %
    
    
    %% Test the stations type (success)
     
    station_test = [4; 2];
    fcn_DebugTools_checkInputsToFunctions(station_test, 'stations');
    
    
    %% Test the stations type (fail since only one row)
     
    station_test = 4;
    fcn_DebugTools_checkInputsToFunctions(station_test, 'stations');
    
    %% Path
    %
    %   _____      _   _
    %  |  __ \    | | | |
    %  | |__) |_ _| |_| |__
    %  |  ___/ _` | __| '_ \
    %  | |  | (_| | |_| | | |
    %  |_|   \__,_|\__|_| |_|
    %
    %
    
    
    %% Test the path type (success)
     
    path_test = [4 1; 2 1];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path');
    
    
    %% Test the path type (fail since only one column)
     
    path_test = [4; 2];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path');
    
    %% Test the path type (fail since only one row)
     
    path_test = [4 2];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path');
    
    %% path2or3D
    %
    %               _   _     ___           ____  _____
    %              | | | |   |__ \         |___ \|  __ \
    %   _ __   __ _| |_| |__    ) |___  _ __ __) | |  | |
    %  | '_ \ / _` | __| '_ \  / // _ \| '__|__ <| |  | |
    %  | |_) | (_| | |_| | | |/ /| (_) | |  ___) | |__| |
    %  | .__/ \__,_|\__|_| |_|____\___/|_| |____/|_____/
    %  | |
    %  |_|
    
    %% Test the path2or3D type (success)
     
    path_test = [4 1; 2 1];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');
    
    path_test = [4 1 0; 2 1 4];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');
    
    %% Test the path type (fail since only one column)
     
    path_test = [4; 2];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');
    
    %% Test the path type (fail since only one row)
     
    path_test = [4 2 1];
    fcn_DebugTools_checkInputsToFunctions(path_test, 'path2or3D');
    
    
    %% Paths
    %
    %   _____      _   _
    %  |  __ \    | | | |
    %  | |__) |_ _| |_| |__  ___
    %  |  ___/ _` | __| '_ \/ __|
    %  | |  | (_| | |_| | | \__ \
    %  |_|   \__,_|\__|_| |_|___/
    %
    %
    
    
    %% Test the paths type (success)
     
    paths_test = [4 1; 2 1; 3 2];
    fcn_DebugTools_checkInputsToFunctions(paths_test, 'paths');
    
    
    %% Test the paths type (fail since only one column)
     
    paths_test = [4; 2];
    fcn_DebugTools_checkInputsToFunctions(paths_test, 'paths');
    
    %% Test the paths type (fail since only two rows)
     
    paths_test = [4 2; 0 0];
    fcn_DebugTools_checkInputsToFunctions(paths_test, 'paths');
    
    %% Structure Types
    %
    %    _____ _                   _
    %   / ____| |                 | |
    %  | (___ | |_ _ __ _   _  ___| |_ _   _ _ __ ___  ___
    %   \___ \| __| '__| | | |/ __| __| | | | '__/ _ \/ __|
    %   ____) | |_| |  | |_| | (__| |_| |_| | | |  __/\__ \
    %  |_____/ \__|_|   \__,_|\___|\__|\__,_|_|  \___||___/
    %
    % See: http://patorjk.com/software/taag/#p=display&f=Big&t=PathLibraryTypes
    
    %% Test the structure type (success)
     
    template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    structure_to_test = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

    
    %% Test the structure type (success since more fields)
     
    template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    structure_to_test  = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{},'temp',{});
    fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

    %% Test the structure type (fail since not a structure)
     
    template_structure = [1 2 3];
    structure_to_test = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

    %% Test the structure type (fail since fields are wrong)
     
    template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    structure_to_test = struct('A',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

    %% Test the structure type (fail since less fields)
     
    template_structure = struct('id',{},'color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    structure_to_test  = struct('color',{},'primitive',{},'primparams',{},'aabb',{},'pointsX',{},'pointsY',{});
    fcn_DebugTools_checkInputsToFunctions(structure_to_test, 'likestructure',template_structure);

    %% Traversal
    %
    %   _______                                 _
    %  |__   __|                               | |
    %     | |_ __ __ ___   _____ _ __ ___  __ _| |
    %     | | '__/ _` \ \ / / _ \ '__/ __|/ _` | |
    %     | | | | (_| |\ V /  __/ |  \__ \ (_| | |
    %     |_|_|  \__,_| \_/ \___|_|  |___/\__,_|_|
    %
    %
    
    
    % (The traversal success case is TEST 20040, above.)
    test_traversal = fcn_INTERNAL_makeTraversal(3);

    %% Test the traversal type (fail since field is missing)
     
    clear test_traversal_bad
    test_traversal_bad = 3;
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Test the traversal type (fail since Z field is missing)
     
    clear test_traversal_bad
    test_traversal_bad.X = 'junk';
    test_traversal_bad.Y = 'junk';
    test_traversal_bad.Station = 'junk';
    
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Test the traversal type (fail since field is not numeric)
     
    clear test_traversal_bad
    test_traversal_bad.X = 'junk';
    test_traversal_bad.Y = 'junk';
    test_traversal_bad.Z = 'junk';
    test_traversal_bad.Station = 'junk';
    
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Test the traversal type (fail since fields are not columns)
     
    clear test_traversal_bad
    test_traversal_bad.X = eye(2);
    test_traversal_bad.Y = eye(2);
    test_traversal_bad.Z = eye(2);
    test_traversal_bad.Station = eye(2);
    
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Test the traversal type (fail since fields have different lengths)
     
    clear test_traversal_bad
    test_traversal_bad.X = [1; 2; 3];
    test_traversal_bad.Y = [1; 2; 3];
    test_traversal_bad.Z = [1; 2; 3];
    test_traversal_bad.Station = [1; 2];
    
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Test the traversal type (fail since Station field is not strictly increasing)
     
    clear test_traversal_bad
    test_traversal_bad.X = [1; 2; 3];
    test_traversal_bad.Y = [1; 2; 3];
    test_traversal_bad.Z = [1; 2; 3];
    test_traversal_bad.Station = [1; 2; 2];
    
    fcn_DebugTools_checkInputsToFunctions(test_traversal_bad, 'traversal');
    
    %% Traversals
    %
    %   _______                                 _
    %  |__   __|                               | |
    %     | |_ __ __ ___   _____ _ __ ___  __ _| |___
    %     | | '__/ _` \ \ / / _ \ '__/ __|/ _` | / __|
    %     | | | | (_| |\ V /  __/ |  \__ \ (_| | \__ \
    %     |_|_|  \__,_| \_/ \___|_|  |___/\__,_|_|___/
    %
    %
    
    % (The traversals success case is TEST 20041, above.)

    %% Test the traversals type (fail since field is missing)
     
    clear test_traversals_bad
    test_traversals_bad = 3;
    fcn_DebugTools_checkInputsToFunctions(test_traversals_bad, 'traversals');
    
    %% Test the traversals type (fail since second index is bad)
     
    clear test_traversals_bad
    test_traversals_bad.traversal{1} = test_traversal;
    
    clear test_traversal_bad
    test_traversal_bad.X = [1; 2; 3];
    test_traversal_bad.Y = [1; 2; 3];
    test_traversal_bad.Z = [1; 2; 3];
    test_traversal_bad.Station = [1; 2; 2];
    
    test_traversals_bad.traversal{2} = test_traversal_bad;
    fcn_DebugTools_checkInputsToFunctions(test_traversals_bad, 'traversals');


end


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|  |_|\__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_errorMessage
function errorMessage = fcn_INTERNAL_errorMessage(callToTry)
% Runs callToTry and returns the message of the error it stops with, or ''
% when it runs without an error
errorMessage = '';
try
    callToTry();
catch thisError
    errorMessage = thisError.message;
    fprintf(1,'  stopped with: %s\n', strtok(thisError.message, newline));
end
end % Ends fcn_INTERNAL_errorMessage

%% fcn_INTERNAL_checkFromHere
function thisError = fcn_INTERNAL_checkFromHere(myPoints)
% Checks myPoints as 2 columns of numbers from inside this function, and
% returns the error it stops with (TEST 20034: the message must name
% myPoints, and the stack must start here)
thisError = [];
try
    fcn_DebugTools_checkInputsToFunctions(myPoints, '2column_of_numbers');
catch thisError
end
assert(~isempty(thisError), 'fcn_INTERNAL_checkFromHere: expected an error');
end % Ends fcn_INTERNAL_checkFromHere

%% fcn_INTERNAL_replayVariables
function replayVariables = fcn_INTERNAL_replayVariables
% The sample variables of TEST 20035, name and value, in the order the
% recorded results use (the same list as
% Project_DebugTools\scratch\claudeRun_makeReplayTableW026C.m)
replayVariables = { ...
    'col3', [1;2;3]; ...
    'scalar', 4; ...
    'row2', [1 2]; ...
    'mat3x2', [1 2; 3 4; 5 6]; ...
    'mat2x2', [1 2; 3 4]; ...
    'mat3x3', magic(3); ...
    'mat5x4', reshape(1:20, 5, 4); ...
    'withNaN', [1; NaN; 3]; ...
    'negative', [-1; 2; 3]; ...
    'zeroIn', [0; 1; 2]; ...
    'nonInteger', [1.5; 2; 3]; ...
    'chars', 'abc'; ...
    'stringScalar', "abc"; ...
    'existingDir', tempdir; ...
    'structAB', struct('a', 1, 'b', 2); ...
    'emptyValue', []};
end % Ends fcn_INTERNAL_replayVariables

%% fcn_INTERNAL_makeTraversal
function traversal = fcn_INTERNAL_makeTraversal(numPoints)
% A made-up traversal of numPoints points along a straight line: fields X,
% Y, Z and Station, each a column of numPoints numbers, Station increasing.
% Stands in for the Path library's sample paths (TESTs 20040-20041, D100).
traversal.X = (0:numPoints-1)';
traversal.Y = zeros(numPoints,1);
traversal.Z = zeros(numPoints,1);
traversal.Station = (0:numPoints-1)';
end % Ends fcn_INTERNAL_makeTraversal

