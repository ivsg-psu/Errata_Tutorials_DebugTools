% script_test_fcn_DebugTools_getTypedInput
% Tests: fcn_DebugTools_getTypedInput
% Every case lists its answers in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES, so
% no person is needed, and clears the list afterwards. The one path that
% needs a person (no list, in a desktop MATLAB: input() waits for typing)
% is plain MATLAB input() and is not run here.
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the test script (W025)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_getTypedInput
%   % * DEMO 10001 shows the plain call a student would type, with no
%   %   % evalc wrapper (Sean Brennan, 2026-12-08 11:51 AM, L018); the
%   %   % check that the prompt is printed moved to TEST 20007
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_getTypedInput
%   % * Calls use CallerName=... (both-form inputs, Q102: A); one
%   %   % section per input form (L016): Name=Value, 'Name',value, any
%   %   % case, old positional form, both forms (error), name with no
%   %   % value (error), CallerName not text (error), FID=-1 (fast)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_getTypedInput (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every section now sets the variables it uses, so it also passes when the
%   % release check runs it on its own (W077). No check changed

% TO-DO:
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - (none yet)

% Keep whatever list was set before this script. This is above the first
% section title on purpose: when the release check runs each section on its
% own, MATLAB runs this part before every one of them (W077).
responsesBeforeTest = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');

%% Set up the workspace
close all

% Start with no list of answers
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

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
% DEMO figures start with 1

fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: ask a question and get the typed answer
figNum = 10001;
fprintf(1,'Figure %.0f: DEMO case: ask a question and get the typed answer\n', figNum);

% For automatic testing only: the next line answers 'y' as if a person
% typed it. To type the answer yourself, skip it and run only the call.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');

userText = fcn_DebugTools_getTypedInput('Continue? Y/N [N]:', CallerName='demoScript');

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');   % back to normal: a person types

% Check the answer
assert(ischar(userText));
assert(strcmp(userText, 'y'));


%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: several answers are taken in turn
figNum = 20001;
fprintf(1,'Figure %.0f: TEST case: several answers are taken in turn\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','first|second|3');
answersSeen = cell(1,3);
evalc('for ith = 1:3, answersSeen{ith} = fcn_DebugTools_getTypedInput(''Next?'', CallerName=''testScript''); end');
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(isequal(answersSeen, {'first','second','3'}));
assert(strcmp(listLeft, '<no scripted answers left>'));

%% TEST case: an empty answer is the same as pressing Enter
figNum = 20002;
fprintf(1,'Figure %.0f: TEST case: an empty answer is the same as pressing Enter\n', figNum);

% In the middle of the list, at the end of the list, and a list of one Enter
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y||n|');
answersSeen = cell(1,4);
evalc('for ith = 1:4, answersSeen{ith} = fcn_DebugTools_getTypedInput(''Next?'', CallerName=''testScript''); end');
listLeft = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(isequal(answersSeen, {'y','','n',''}));
assert(strcmp(listLeft, '<no scripted answers left>'));

%% TEST case: running out of answers stops with an error
figNum = 20003;
fprintf(1,'Figure %.0f: TEST case: running out of answers stops with an error\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','only');
errorID = '';
errorText = '';
try
    evalc('fcn_DebugTools_getTypedInput(''First?'', CallerName=''testScript'');');
    evalc('fcn_DebugTools_getTypedInput(''Second?'', CallerName=''testScript'');');
catch thisError
    errorID = thisError.identifier;
    errorText = thisError.message;
end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(errorID, 'DebugTools:testScript:outOfResponses'), 'Expected outOfResponses, got: %s', errorID);
assert(contains(errorText, 'Second?'), 'The error should name the prompt that ran out');

%% TEST case: under matlab -batch with no list, it stops at once
figNum = 20004;
fprintf(1,'Figure %.0f: TEST case: under matlab -batch with no list, it stops at once\n', figNum);

% This behavior exists only under -batch. In a desktop MATLAB the same
% call is plain input(), which waits for a person, so it is not called
% there (the check below would hang, not fail).
if batchStartupOptionUsed
    setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
    errorID = '';
    try
        fcn_DebugTools_getTypedInput('Anyone there?', CallerName='testScript');
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, 'DebugTools:testScript:needsPerson'), 'Expected needsPerson, got: %s', errorID);
else
    fprintf(1,'   (desktop MATLAB: this case is a -batch behavior; with no list here, input() would wait for typing)\n');
end

%% TEST case: callerName defaults to getTypedInput, and the prompt can be a string
figNum = 20005;
fprintf(1,'Figure %.0f: TEST case: default callerName, and a string prompt\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','<no scripted answers left>');
errorID = '';
try
    evalc('fcn_DebugTools_getTypedInput("A string prompt?");');
catch thisError
    errorID = thisError.identifier;
end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(strcmp(errorID, 'DebugTools:getTypedInput:outOfResponses'), 'Expected the default callerName, got: %s', errorID);

%% TEST case: a prompt that is not text stops with an error
figNum = 20006;
fprintf(1,'Figure %.0f: TEST case: a prompt that is not text stops with an error\n', figNum);

errorID = '';
try
    fcn_DebugTools_getTypedInput(42);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'DebugTools:getTypedInput:badPrompt'), 'Expected badPrompt, got: %s', errorID);

%% TEST case: the prompt and a scripted answer are printed, as if typed
figNum = 20007;
fprintf(1,'Figure %.0f: TEST case: the prompt and a scripted answer are printed, as if typed\n', figNum);

% evalc captures what the call prints, so it can be checked (moved here
% from the DEMO, which shows the plain call)
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
printedText = evalc('userText = fcn_DebugTools_getTypedInput(''Continue? Y/N [N]:'', CallerName=''testScript'');');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(strcmp(userText, 'y'));
assert(contains(printedText, 'Continue? Y/N [N]:y   (scripted answer)'));

% The next sections check each way of giving the optional inputs (L016).
% A list holding only the "none left" marker makes the call stop at once
% with DebugTools:<CallerName>:outOfResponses, so the error's identifier
% shows which CallerName the function used.

%% TEST case: CallerName given as Name=Value
figNum = 20008;
fprintf(1,'Figure %.0f: TEST case: CallerName given as Name=Value\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', CallerName='nameValueForm'));
assert(strcmp(errorID, 'DebugTools:nameValueForm:outOfResponses'), 'Got: %s', errorID);

%% TEST case: CallerName given as 'Name',value (comma form)
figNum = 20009;
fprintf(1,'Figure %.0f: TEST case: CallerName given as ''Name'',value\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'CallerName', 'commaForm'));
assert(strcmp(errorID, 'DebugTools:commaForm:outOfResponses'), 'Got: %s', errorID);

%% TEST case: option names match in any case
figNum = 20010;
fprintf(1,'Figure %.0f: TEST case: option names match in any case\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', callername='lowerCase'));
assert(strcmp(errorID, 'DebugTools:lowerCase:outOfResponses'), 'Got: %s', errorID);

% FID in lower case: the scripted answer is printed to fid 1
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
printedText = evalc('userText = fcn_DebugTools_getTypedInput(''Lower?'', fid=1);');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(strcmp(userText, 'y'));
assert(contains(printedText, 'Lower?y   (scripted answer)'));

%% TEST case: the old positional form still works
figNum = 20011;
fprintf(1,'Figure %.0f: TEST case: the old positional form still works\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'oldForm'));
assert(strcmp(errorID, 'DebugTools:oldForm:outOfResponses'), 'Got: %s', errorID);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','y');
printedText = evalc('userText = fcn_DebugTools_getTypedInput(''Old?'', ''oldForm'', 1);');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
assert(strcmp(userText, 'y'));
assert(contains(printedText, 'Old?y   (scripted answer)'));

%% TEST case: an input given both ways stops with an error
figNum = 20012;
fprintf(1,'Figure %.0f: TEST case: an input given both ways stops with an error\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'oldForm', CallerName='newForm'));
assert(strcmp(errorID, 'DebugTools:getTypedInput:bothForms'), 'Got: %s', errorID);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'oldForm', 1, FID=1));
assert(strcmp(errorID, 'DebugTools:getTypedInput:bothForms'), 'Got: %s', errorID);

%% TEST case: an option name with no value stops with an error
figNum = 20013;
fprintf(1,'Figure %.0f: TEST case: an option name with no value stops with an error\n', figNum);

% A lone 'CallerName' lands in the positional callerName slot
errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'CallerName'));
assert(strcmp(errorID, 'DebugTools:getTypedInput:nameWithoutValue'), 'Got: %s', errorID);

% A lone 'FID' after a callerName lands in the positional fid slot, where
% the arguments block's mustBeNumeric stops it
errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', 'oldForm', 'FID'));
assert(strcmp(errorID, 'MATLAB:validators:mustBeNumeric'), 'Got: %s', errorID);

%% TEST case: a CallerName that is not text stops with an error
figNum = 20014;
fprintf(1,'Figure %.0f: TEST case: a CallerName that is not text stops with an error\n', figNum);

errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(@() fcn_DebugTools_getTypedInput('Q?', CallerName=42));
assert(strcmp(errorID, 'DebugTools:getTypedInput:badCallerName'), 'Got: %s', errorID);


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
% FAST Mode figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - FAST MODE prints nothing
figNum = 80001;
fprintf(1,'Figure %.0f: FAST mode: the answer comes back, nothing is printed\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','fast');
printedText = evalc('userText = fcn_DebugTools_getTypedInput(''Quick?'', ''testScript'', -1);');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(userText, 'fast'));
assert(isempty(printedText), 'Fast mode should print nothing');

%% FAST MODE given as FID=-1 (Name=Value)
figNum = 80002;
fprintf(1,'Figure %.0f: FAST mode given as FID=-1: the answer comes back, nothing is printed\n', figNum);

setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','fast');
printedText = evalc('userText = fcn_DebugTools_getTypedInput(''Quick?'', CallerName=''testScript'', FID=-1);');
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');

assert(strcmp(userText, 'fast'));
assert(isempty(printedText), 'Fast mode should print nothing');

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

% (none yet)

%% Fail conditions
if 1==0
    %% A person must type: no list, desktop MATLAB (waits for typing)
    fcn_DebugTools_getTypedInput('Type anything:');
end

%% Put back the list that was set before this script
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', responsesBeforeTest);
fprintf(1,'script_test_fcn_DebugTools_getTypedInput: ALL CASES PASSED\n');

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% fcn_INTERNAL_errorIDWithNoAnswersLeft
function errorID = fcn_INTERNAL_errorIDWithNoAnswersLeft(callToTry) %#ok<INUSD> % used inside the evalc text below
% Runs callToTry with a scripted list that is already used up, and returns
% the identifier of the error it stops with ('' if it does not stop).
% The list is cleared afterwards, even on an error.
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','<no scripted answers left>');
errorID = '';
try
    evalc('callToTry()');
catch thisError
    errorID = thisError.identifier;
end
setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','');
end % Ends fcn_INTERNAL_errorIDWithNoAnswersLeft
