function [answers, timelog, screens, flagsScreenCleared] = fcn_DebugTools_menuManageSelections(selections, fid, options)
% fcn_DebugTools_menuManageSelections
% A powerful menu tool that allows user to define menu options that auto-execute code.
% The settings in "selections" structure define how menu operates.
%
% FORMAT:
%
%      [answers, timelog, screens, flagsScreenCleared] = fcn_DebugTools_menuManageSelections(selections, (FID=fid), (ClearScreen="afterFirst"))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_menuManageSelections(selections, (fid)), still
%      works, for existing callers.
%
% INPUTS:
%
%      selections: a structure defining inputs and function calls to the
%      menu system
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FID: kept for the IVSG calling pattern. The menu always prints to
%      the console; any other value is not used today. If set to -1, skips
%      the input checks and debugging; the menu still shows.
%
%      ClearScreen: when the Command Window is cleared (in any case):
%        "afterFirst"  (the default) not before the menu's first screen, so
%                      what a demo printed while it started (the installs,
%                      the path clean-up) can still be read above the menu;
%                      then before every later screen
%        "always"      before every screen, the first included
%        "never"       not at all: each screen prints below the last
%      A menu opened from another menu's line has a first screen of its own.
%
%      OPTIONAL FIELDS of selections (W022, from Templates' request C):
%
%      IsSubmit: true on the line that submits. Picking that line while a
%      numbered question has no answer asks "Do you really want to submit
%      this?". If selections has no IsSubmit field, the line typed as 's'
%      is the submit line, as before. A menu with the field but no line
%      marked true (a menu of demos) never asks.
%
%      IsDefaultWhenDone: true on the line that pressing Enter picks once
%      every numbered question has an answer (for a menu of demos, 'q').
%      If no line is marked, the IsSubmit line is used, or else 's', as
%      before.
%
%      HEADER LINES AND QUESTION BREAKS (W023). These add text around the
%      table only: they are not rows, so answers{k} still belongs to
%      selections(k) and grading is unchanged.
%
%      MenuHeader (read from selections(1) only): lines printed between
%      the calling script's name and the table. Text is one paragraph; a
%      cell array is one line per entry ('' is a blank line). Long lines
%      wrap to the table's width.
%
%      BreakBefore (on the question the break comes before): true leaves
%      a blank gap; text, or a cell array of lines printed in order ('' is
%      a blank line), adds instructions about the questions above, the
%      questions below, or both. Empty or false: no break.
%
%      BreakWrap (on the same line as BreakBefore): 'question' (the
%      default) wraps the break text inside the question column; 'full'
%      wraps it across the whole table.
%
%      Example:
%
%      selections(1).MenuHeader = {'Week 2 Quiz', 'Answer every question.'};
%      selections(4).BreakBefore = {'For the above questions, show your work.', ...
%          '', 'For the following questions, assume a 2 m long vehicle:'};
%      selections(4).BreakWrap = 'full';
%
%      SCRIPTED ANSWERS, so a test can run the menu with no person:
%
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','1|7|q')
%
%      Each prompt (the menu choice, "really submit?", a question's
%      answer) takes the next answer from the list, separated by '|'; an
%      empty answer ('1||q') is the same as pressing Enter. Menus opened
%      from a menu's own lines take their answers from the same list.
%      While the list is set: the screen is not cleared, pause does not
%      wait, and answers are neither loaded from nor saved to the Data
%      folder. Running out of answers stops with an error. Clear it after
%      the test with setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','').
%      Under matlab -batch with no list set, the menu stops with an error
%      at once instead of waiting for a person.
%
%      CODE STRINGS (FunctionPreMenu, FunctionSubmission, FunctionMore):
%      the menu runs them with eval, where the answers so far can be read
%      and changed under either of two names, answers or responses (the
%      same value; W031). Older strings that say answers{1} keep working;
%      responses is a name that does not read as personal data. If a
%      string changes both, answers wins. A responses that is not a cell
%      array of the same size is taken as the string's own variable: it
%      leaves the answers alone, and is reset before the next string runs.
%
%      NAMES IN SELECTIONS: the field names a caller adds (such as
%      ProblemTagString) and the variables its code strings make (such as
%      submissionCodeString) are the caller's own choice; the menu does
%      not read them. They are tags for problems and answers, not personal
%      data.
%
% OUTPUTS:
%
%      answers: a cell array, one entry per line of selections, holding
%      each line's answer (empty where none was given).
%
%      timelog: a cell array of datetimes: when the answers were started,
%      then one after each menu choice.
%
%      screens: a cell array, one entry per time the menu was shown, each
%      a column of the lines printed, as plain text (no colors), exactly as
%      they read on screen. A test checks the menu's layout here, the same
%      way in the MATLAB desktop and under matlab -batch, because colored
%      text cannot be read back from the desktop's Command Window (B009).
%
%      flagsScreenCleared: a logical column, one per entry of screens: true
%      where the Command Window was cleared before that screen. With
%      scripted answers nothing is cleared, and it says where it would have
%      been, so a test can check ClearScreen.
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%      fcn_DebugTools_cprintf
%      fcn_DebugTools_debugPrintStringToNCharacters
%      fcn_DebugTools_wrapLongText
%
% EXAMPLES:
%
% See the script: script_test_fcn_DebugTools_menuManageSelections
% for a full test suite.
%
% This function was written on 2026_01_12 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - first write of the code
%
% 2026_01_18 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Reset bad input counter if good input detected
%   % * Allow multi-line questions if wrap-around needed for long text
%   % * Fixed bug where only part of line is being highlighted bold
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Now checks for empty entries prior to submitting
%   % * Now allows cell array of eval commands instead of one string
%   % * Now saves answers thus far into a holding "answers" data file
%   % * Saves the timeLog now
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Fixed bug where deactivated questions were still printing as active
%
% 2026_01_27 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Updated the previous answers datafile naming to avoid prior
%   %   % assignments putting data into future assignments.
% 
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Fixed incorrect capitalization in fcn_DebugTools_wrapLongText
% 
% 2026_09_24 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Added pre-menu options
%
% 2026_09_24b by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Minor bug fixes
%
% 2026_09_24c by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Added ability to check which directory we are working out of, and
%   %   % switch to this
%
% 2026_09_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Fixed bug where command to eval being empty causes crashed code
%
% 2026_10_02 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Added print of calling function to top
%
% 2026_10_09 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Improved the try-catch statements to increase verbosity
%
% 2026_10_09b by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Added flag_initializeAnswers to check if starting correctly
%
% 2026_10_09c by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Added answers and timelog as outputs
%
% 2026_10_19 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Fixed bug where calling path might be from Functions folder 
%   % * Do not want to shift into this subfolder
%
% 2026_10_19b by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Another bug fix to avoid situation where editor is included in path
%
% 2026_11_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_menuManageSelections
%   % * Fixed bug where answers were not initializing to defaults in menu
%   % * Fixed issue where missing or blank answers were not counted as
%   %   % empty
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_menuManageSelections (W022, Templates' request C)
%   % * Optional fields IsSubmit and IsDefaultWhenDone: the "really
%   %   % submit?" check and the all-answered default no longer have to be
%   %   % the letter 's' (a demo menu's 's' is "start over")
%   % * Scripted answers from MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES, so a
%   %   % test can run the menu (and menus it opens) with no person: no
%   %   % clearing of the screen, no pause, no Data file; a clear error when answers run out,
%   %   % or under matlab -batch with none given
%   % * Every prompt goes through fcn_INTERNAL_getInput
%   % * OUTPUTS in the header now name answers and timelog
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_menuManageSelections (W023)
%   % * Optional fields MenuHeader (lines above the table), BreakBefore
%   %   % (a gap or instructions between question groups) and BreakWrap
%   %   % ('question' or 'full' width). Menus without them print as before.
%   % * Each screen is now built as data (plain text lines, with a color
%   %   % for each piece), then printed; a new third output, screens,
%   %   % returns every screen shown, so tests check the layout the same
%   %   % way in the desktop and under matlab -batch (B009)
%   % * Text is printed as a value, never as a format, so a '%' or '\' in
%   %   % a question, answer, header or break prints as typed (B008, for
%   %   % the menu)
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_menuManageSelections
%   % * Both-form inputs (W026, KIT-D031): FID may be given as a
%   %   % Name=Value option; the old positional fid still works. Giving
%   %   % both is an error (DebugTools:menuManageSelections:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * Header: FID is not used for printing (it said "a FID number to
%   %   % print results", and that -1 stops prints); the behavior is unchanged
%   % * Code strings see the answers as responses too, the same value as
%   %   % answers, which keeps working (W031, D078); new helper
%   %   % fcn_INTERNAL_mergeResponses keeps whichever name a string changed
%   % * Header: code strings, and that the names a caller adds in
%   %   % selections are its own tags, not personal data (W031)
%   % * fcn_INTERNAL_menuVerifyChoice and fcn_INTERNAL_prepDataForSave
%   %   % close with "end % Ends <their name>" (W027 a); comments only
%   % * The "IVSG template: function v1.0" line added (W027 e); no change to the code
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_menuManageSelections (W051, VDClass's request W100)
%   % * New option ClearScreen="always", "afterFirst" or "never". The
%   %   % default, "afterFirst", no longer clears the Command Window before
%   %   % the first screen, which wiped what a demo had printed before it
%   % * New fourth output, flagsScreenCleared
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_menuManageSelections (W068, VDCore's request W005)
%   % * A line break after the "not all answers have been filled out"
%   %   % warning, so "Do you really want to submit this?" starts on its
%   %   % own line

% TO-DO:
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - (add items here)

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
	selections                           % the menu's structure
	fid {mustBeNumeric} = []             % OLD positional form, kept so existing calls still work
	options.FID {mustBeNumeric} = []     % NEW Name=Value form
	% mustBeNumeric: text such as a lone 'FID' (a name with no value)
	% lands in the positional slot; it must stop with an error, not pass
	options.ClearScreen {mustBeTextScalar} = 'afterFirst'
end

% Merge the two forms of FID (KIT-D031): use whichever was given; giving
% both is an error, since it is not clear which one was meant
if ~isempty(fid) && ~isempty(options.FID)
	error('DebugTools:menuManageSelections:bothForms', ...
		'FID was given twice, as the old positional input (%s) and as FID=%s. Give it once, as FID=...', ...
		mat2str(fid), mat2str(options.FID));
end
if isempty(fid)
	fid = options.FID;
end

% Which of the ClearScreen choices was given, in any case?
clearScreenChoices = {'always','afterFirst','never'};
isClearScreenChoice = strcmpi(char(options.ClearScreen), clearScreenChoices);
if ~any(isClearScreenChoice)
	error('DebugTools:menuManageSelections:badClearScreen', ...
		'ClearScreen must be one of: "%s".', strjoin(clearScreenChoices, '", "'));
end
clearScreen = clearScreenChoices{isClearScreenChoice};

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FID is given a value of -1,
% which is not a valid file ID.
flag_max_speed = 0;
if isequal(fid,-1)
	flag_do_debug = 0; %     % Flag to plot the results for debugging
	flag_check_inputs = 0; % Flag to perform input checking
	flag_max_speed = 1;
else
	% Check to see if we are externally setting debug mode to be "on"
	flag_do_debug = 0; %     % Flag to plot the results for debugging
	flag_check_inputs = 1; % Flag to perform input checking
	MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
	MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
	if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
		flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
		flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
	end
end

% flag_do_debug = 1;

if flag_do_debug
	st = dbstack; %#ok<*UNRCH>
	fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
	debug_figNum = 999978; %#ok<NASGU>
else
	debug_figNum = []; %#ok<NASGU>
end

%% check input arguments
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if 0 == flag_max_speed
	if flag_check_inputs == 1
		% (The number of inputs is checked by MATLAB, from the arguments
		% block above.)

		% Check the table_data input
		% fcn_DebugTools_checkInputsToFunctions(table_data, '_of_chars');

		% Check the header_strings input
		% fcn_DebugTools_checkInputsToFunctions(header_strings, '_of_chars');

		% Check the numChars input
		% fcn_DebugTools_checkInputsToFunctions(numChars, '_of_integers');

	end
end


% Check to see if user specifies fid?
% (fid is not used below: the menu always prints to the console)
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(fid)
	flag_do_plots = 1;
end


%% Start of main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% Determine the calling function
callStack = dbstack;
callingFunctionName = callStack(2).name;

% Are the answers scripted (a test), or typed by a person? (W022)
flag_scriptedAnswers = ~isempty(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'));
if ~flag_scriptedAnswers && fcn_INTERNAL_isBatchMATLAB()
	% Under matlab -batch nobody can type, and input() would fail with a
	% message that does not say why
	error('DebugTools:menuManageSelections:needsPerson', ...
		['The menu in %s needs a person to type answers, and this MATLAB was started with -batch. ' ...
		'For a test, list the answers first, for example: setenv(''MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'',''1|7|q'')'], ...
		callingFunctionName);
end
if flag_scriptedAnswers
	% pause must not wait for a key while a test runs the menu, including
	% the pauses in the menu lines' own commands. The old setting comes
	% back when this function ends, even after an error.
	pauseStateBefore = pause('query');
	pause('off');
	pauseCleanup = onCleanup(@() pause(pauseStateBefore));
end


numQuestions = length(selections);

% Count the number of integer questions
numIntegerQuestions = 0;
for ith_question = 1:length(selections)
    if ~isnan(str2double(selections(ith_question).MenuChar))
        numIntegerQuestions = ith_question;
    else
        break
    end
end
%numIntegerQuestions = (numQuestions-2);

% Initialize count of bad inputs and loop flag
numBadInputs = 0;
numBadOptionInputs = 0; %#ok<NASGU>

% Make sure we are in the right directory
st = dbstack;
if contains(st(end).name,'LiveEditor')
    st = st(1:end-1);
end
callingScriptName = st(end).name;
callingScriptAndPathName = which(callingScriptName);
callingPath = fileparts(callingScriptAndPathName);
if contains(callingPath,{'Assignments','Functions'}) 
    if contains(callingPath,{'Assignments'})
    	actualPathDirty = extractBefore(callingPath,'Assignments');
    elseif contains(callingPath,{'Functions'})
        actualPathDirty = extractBefore(callingPath,'Functions');
    else
        error('Unknown option encountered?')
    end

	% Clean up any file separators
	actualPath = fileparts(actualPathDirty);
else
	actualPath = callingPath;
end
if ~flag_scriptedAnswers && ~strcmp(actualPath,pwd)
	% (Not when scripted: a test's calling function lives in the test's
	% own folder, and a scripted menu uses no files in the repo.)
	warning('It appears that the code is not working out of the root folder. Changing automatically into folder: \n%s.', actualPath);
	fprintf('Hit any key to perform directory change.');
	pause;
	cd(actualPath);

end



% Load prior answers, if any
if isfield(selections, 'AssignmentString') && ~isempty(selections(1).AssignmentString)
	answersFileName = fullfile(pwd,'Data',cat(2,'answersSoFar_',selections(1).AssignmentString,'.mat'));
else
	answersFileName = fullfile(pwd,'Data','answersSoFar.mat');
end

flag_initializeAnswers = true;
if ~flag_scriptedAnswers && exist(answersFileName,'file')
	% (A scripted run always starts from the default answers.)
	load(answersFileName,'answers', 'timelog');    
    flag_initializeAnswers = false;
    if length(answers)~=numQuestions
        flag_initializeAnswers = true;
    end
end
if flag_initializeAnswers
	% Initialize answers
	answers = cell(numQuestions,1);
	for ith_question = 1:numQuestions
		answers{ith_question} = selections(ith_question).AnswerDefault;
	end
	missingData = [find(contains(answers,'missing')); find(strcmp(answers,' '))];
	for ith_data = 1:length(missingData)
		thisIndex = missingData(ith_data);
		answers{thisIndex} = [];
	end

	% Initialize timelog
	timelog = cell(1,1);
	timelog{1,1} = datetime('now');
end

% Header lines and question breaks (W023): checked once, before the menu
% opens, so a mistake in them stops with a clear message
fcn_INTERNAL_checkHeaderAndBreakFields(selections);
menuHeaderLines = fcn_INTERNAL_menuHeaderLines(selections);

% Every screen shown, as plain text lines (the third output)
screens = cell(0,1);
flagsScreenCleared = false(0,1);

flag_exitMain = 0;
while 0==flag_exitMain

	% If the first answer is non-empty, all menu options are allowed
	if ~isempty(answers{1})
		for ith_selection = 1:length(selections)
			selections(ith_selection).isAllowableMenuOption = true;
		end
	end

	%%%
	% Run the pre-menu functions
	for ith_selection = 1:length(selections)
		if isfield(selections, 'FunctionPreMenu') && ~isempty(selections(ith_selection).FunctionPreMenu)
			commandToEval = selections(ith_selection).FunctionPreMenu;
			if ischar(commandToEval)
				if ~isempty(commandToEval)
					commandToRun = sprintf(commandToEval);
					answersBefore = answers; responses = answers; % W031: both names
					try
						eval(commandToRun);
					catch ME
						warning('Command failed: %s',commandToRun);
						rethrow(ME)
					end
					answers = fcn_INTERNAL_mergeResponses(answersBefore, answers, responses);
				end
			elseif iscell(commandToEval)
				for ith_cell = 1:length(commandToEval)
					if ~isempty(commandToEval{ith_cell})
						stringToPrint = commandToEval{ith_cell};
						commandToRun = sprintf(stringToPrint);
						answersBefore = answers; responses = answers; % W031: both names
						try
							eval(commandToRun);
						catch ME
							warning('Command failed: %s',commandToRun);
							rethrow(ME)
						end
						answers = fcn_INTERNAL_mergeResponses(answersBefore, answers, responses);
					end
				end
			else
				error('Unrecognized type found in selections(actualIndex).MenuChar');
			end
		end
	end

	%%%%%
	% What are allowable actions right now?
	[allowableOptions, associatedIndices] = fcn_INTERNAL_setAllowableMenuOptions(selections);	


	%%%%%
	%  Define default menu choice

	% Find first answer index that is not answered
	answerIndex = find(cellfun(@isempty, answers), 1);
	if ~isempty(answerIndex) && (answerIndex<=numIntegerQuestions)
		defaultMenuChoice = sprintf('%.0f',answerIndex);
	else
		% Every numbered question has an answer (W022: the caller may
		% name this default; 's' if not, as before)
		defaultMenuChoice = fcn_INTERNAL_defaultWhenDone(selections);
	end
	matchedIndices = strcmpi(defaultMenuChoice,allowableOptions);
	firstMatch = find(matchedIndices,1);
	if isempty(firstMatch)
		firstMatch = 1;
	end
	selectedOptionCharacters = allowableOptions{firstMatch};

	%%%%%
	% Show user choices
	flagIsFirstScreen = isempty(screens);
	flagClearNow = strcmp(clearScreen,'always') || (strcmp(clearScreen,'afterFirst') && ~flagIsFirstScreen);
	flagsScreenCleared(end+1,1) = flagClearNow; %#ok<AGROW>
	if ~flag_scriptedAnswers
		% (Not when scripted, so a test's printed output is kept.)
		if flagClearNow
			eval(cat(2,'cl','c')); % Make cl+c command hidden so will not throw warnings
		else
			fprintf(1,'\n'); % a blank line between the menu and what is above it
		end
	end
	% Build the screen as data (each line as plain text, with a color for
	% each piece), then print it. The same data is kept in "screens", so
	% a test can check what was shown in any MATLAB, desktop or not (B009).
	[cellArray, printStyle, fullWidthBreaks] = fcn_INTERNAL_buildCellArray(selections, answers, selectedOptionCharacters);
	screenLines = fcn_INTERNAL_buildScreen(callingFunctionName, cellArray, printStyle, fullWidthBreaks, menuHeaderLines);
	fcn_INTERNAL_printScreen(screenLines);
	screens{end+1,1} = {screenLines.Text}'; %#ok<AGROW>


	%%%%
	% Get user choice
	mainMenuChoice = fcn_INTERNAL_getInput(sprintf('What option do you want to choose? [default = %s]:',defaultMenuChoice));
	if isempty(mainMenuChoice)
		mainMenuChoice = defaultMenuChoice;
	end
	fprintf(1,'Selection chosen: -->  %s\n',mainMenuChoice);

	%%%%
	% Catch any bad inputs
	if ~any(strcmpi(mainMenuChoice,allowableOptions))
		numBadInputs = numBadInputs + 1;
		if numBadInputs>3
			fprintf(1,'Too many failed inputs: %.0f of 3 allowed. Exiting.\n',numBadInputs);
			flag_exitMain = 1;
		else
			fprintf(1,'Unrecognized or unallowed option: %s. Try again (try %.0f of 3) \n ', mainMenuChoice, numBadInputs);
		end
		fprintf(1,'Hit any key to continue.\n');
		pause;
	else

		% Check if user is submitting. If so, make sure all answers are
		% filled in OR that user accepts this.
		flagKeepGoing = true;
		if fcn_INTERNAL_isSubmitChoice(selections, mainMenuChoice, allowableOptions, associatedIndices)
			% Check that all entries are filled in
			answerIndex = find(cellfun(@isempty, answers), 1);
			if ~isempty(answerIndex) && (answerIndex<=numIntegerQuestions)
				flagKeepGoing = false;
				fcn_DebugTools_cprintf('*Red',sprintf('WARNING: not all answers have been filled out (see, for example, question %.0f)!',answerIndex));
				fprintf(1,'\n'); % so the question starts on its own line (W068)
				reallySureSubmitChoice = fcn_INTERNAL_getInput(sprintf('Do you really want to submit this? [default = ''n'']:'));
				if isempty(reallySureSubmitChoice)
					reallySureSubmitChoice = 'n';
				end
				fprintf(1,'Selection chosen: -->  %s\n',reallySureSubmitChoice);
				if ~any(strcmpi(reallySureSubmitChoice,{'n', 'y'}))
					fprintf(1,'Unrecognized user choice: %s. Assuming the choice is NO. \n ', reallySureSubmitChoice);
					fprintf(1,'Hit any key to continue.\n');
					pause;
				end
				if strcmpi(reallySureSubmitChoice,'y')
					flagKeepGoing = true;
				end
			end
		end

		% Should the submission or entry continue?
		if flagKeepGoing
			numBadInputs = 0;
			matchedIndices = strcmpi(mainMenuChoice,allowableOptions);
			firstMatch = find(matchedIndices,1);
			actualIndex = associatedIndices(firstMatch,1);
			selectedOptionCharacters = selections(actualIndex).MenuChar; %#ok<NASGU>
			commandToEval = selections(actualIndex).FunctionSubmission;
			if ischar(commandToEval)
				if ~isempty(commandToEval)
					commandToRun = sprintf(commandToEval);
					answersBefore = answers; responses = answers; % W031: both names
					try
						eval(commandToRun);
					catch ME
						warning('Command failed: %s',commandToRun);
						rethrow(ME)
					end
					answers = fcn_INTERNAL_mergeResponses(answersBefore, answers, responses);
				end
			elseif iscell(commandToEval)
				for ith_cell = 1:length(commandToEval)
					if ~isempty(commandToEval{ith_cell})
						commandToRun = sprintf(commandToEval{ith_cell});
						answersBefore = answers; responses = answers; % W031: both names
						try
							eval(commandToRun);
						catch ME
							warning('Command failed: %s',commandToRun);
							rethrow(ME)
						end
						answers = fcn_INTERNAL_mergeResponses(answersBefore, answers, responses);
					end
				end
			else
				error('Unrecognized type found in selections(actualIndex).MenuChar');
			end

		end
	end

	% Save the answers
	timelog{end+1,1} = datetime('now'); %#ok<AGROW>
	if ~flag_scriptedAnswers
		% (Not when scripted: a test must not change a person's saved
		% answers.)
		save(answersFileName,'answers', 'timelog');
	end

end % Ends while loop for menu

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 1 == flag_do_plots
	%     figure(figNum);
	%     clf;
	%     hold on;
	%     grid on;
	%
	%

end % Ends the flag_do_plot if statement

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends the main function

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

%% fcn_INTERNAL_buildCellArray
function [cellArray, printStyle, fullWidthBreaks] = fcn_INTERNAL_buildCellArray(selections, answers, selectedOptionCharacters)
% cellArray is what is being printed, a list of strings
% printStyle is which style to use:
% 1 = default
% 2 = bold
% 3 = grey (not allowed yet)
% 4 = break text (W023)
% fullWidthBreaks lists the breaks printed across the whole table (W023):
% AfterRow is the number of table rows printed before the break, Lines
% its text, not yet wrapped.

numRows = length(selections);

% Selection, Q#, Text, More, Answer
numCols = 5;
cellArray = cell(numRows, numCols);
printStyleCell = cell(numRows,1);
fullWidthBreaks = struct('AfterRow', {}, 'Lines', {});

numActualRows = 0;
for ith_row = 1:numRows

	% A question break before this line? (W023) A gap is one blank row; a
	% break in the question column is a blank row, its lines, a blank row;
	% a full-width break is printed between pieces of the table.
	[flagHasBreak, breakLines, wrapMode] = fcn_INTERNAL_breakForRow(selections, ith_row);
	if flagHasBreak
		if isempty(breakLines)
			rowTexts = {' '};
		elseif strcmp(wrapMode, 'full')
			fullWidthBreaks(end+1).AfterRow = numActualRows; %#ok<AGROW>
			fullWidthBreaks(end).Lines = breakLines;
			rowTexts = {};
		else
			rowTexts = [{' '}; fcn_INTERNAL_wrapLines(breakLines, 50); {' '}];
		end
		for ith_breakRow = 1:numel(rowTexts)
			numActualRows = numActualRows+1;
			cellArray(numActualRows, :) = {' ', ' ', rowTexts{ith_breakRow}, ' ', ' '};
			printStyleCell{numActualRows,1} = 4;
		end
	end

	numActualRows = numActualRows+1;

	flagIsSelected = strcmp(selectedOptionCharacters,selections(ith_row).MenuChar);
	if flagIsSelected
		printStyleCell{numActualRows,1} = 2;
	else
		printStyleCell{numActualRows,1} = 1;
	end

	flagIsAllowable = selections(ith_row).isAllowableMenuOption;
	if ~flagIsAllowable
		printStyleCell{numActualRows,1} = 3;
	end

	cellArray{numActualRows, 1} = fcn_INTERNAL_isSelectedString(flagIsSelected); % Selection arrow
	cellArray{numActualRows, 2} = selections(ith_row).MenuChar;      % Question Character

	originalText = selections(ith_row).Text;

	% Split by \n values	
	textCellArray= split(originalText,'\n');

	% Check for wrapping
	finalText = [];
	for ith_text = 1:size(textCellArray,1)
		thisWrappedText = fcn_DebugTools_wrapLongText(textCellArray{ith_text},50);
		thisSplitWrappedText = split(thisWrappedText,'\n');
		finalText = [finalText; thisSplitWrappedText]; %#ok<AGROW>
	end

	cellArray{numActualRows, 3} = finalText{1};  % Question Text


	if ~isempty(selections(ith_row).FunctionMore)
		cellArray{numActualRows, 4} = 'Yes'; % More Info Function
	else
		cellArray{numActualRows, 4} = ''; % No More Info Function
	end

	if isempty(answers{ith_row})
		cellArray{numActualRows, 5} = selections(ith_row).AnswerDefault; % Default Answer
	else
		cellArray{numActualRows, 5} = answers{ith_row}; % User's Answer
	end

	% Check for multi-line case
	if size(finalText,1)>1
		for ith_extraRow = 1:(size(finalText,1)-1)
			numActualRows = numActualRows+1;
			cellArray{numActualRows, 1} = ' ';
			cellArray{numActualRows, 2} = ' ';
			cellArray{numActualRows, 3} = cat(2,'  ',finalText{ith_extraRow+1});
			cellArray{numActualRows, 4} = ' ';
			cellArray{numActualRows, 5} = ' ';

			printStyleCell{numActualRows,1} = printStyleCell{numActualRows-1,1};
		end
	end

end

printStyle = cell2mat(printStyleCell);
end % Ends fcn_INTERNAL_buildCellArray


%% fcn_INTERNAL_isSelectedString
function stringIsSelected = fcn_INTERNAL_isSelectedString(flagIsSelected)

% Draws selection arrow
if flagIsSelected
	stringIsSelected = '-->'; % Indicate selection with an arrow
else
	stringIsSelected = '   '; % No selection
end

end % Ends fcn_INTERNAL_isSelectedString


%% fcn_INTERNAL_buildScreen
function screenLines = fcn_INTERNAL_buildScreen(callingFunctionName, cellArray, printStyle, fullWidthBreaks, menuHeaderLines)
% Builds one screen of the menu as data, without printing it (B009). Each
% line has Text (the line as plain text, exactly as it reads on screen)
% and Pieces (one row per piece: its text, and its color for cprintf, ''
% for plain). In order: the calling script's name, the header lines (if
% any) and a blank line, the column titles, then the table rows, with each
% full-width break (a blank line, its lines, a blank line) between them.
% The layout is the one fcn_DebugTools_debugPrintTableToNCharacters prints
% for a column width of -1, so menus without the W023 fields look as before.

columnTitles = {'Selection', '#', 'Question:', 'More Help?', 'Answer'};

% The color of each column, one row per print style (see
% fcn_INTERNAL_buildCellArray): 1 default, 2 bold (selected), 3 grey (not
% allowed yet), 4 break text
styleColors = [...
	{''},             {''},             {''},             {'Green'},         {'Red'};
	{'*Black'},       {'*Black'},       {'*Black'},       {'*Green'},        {'*Red'};
	{'[0.8 0.8 0.8]'},{'[0.8 0.8 0.8]'},{'[0.8 0.8 0.8]'},{'[0.8 0.8 0.8]'}, {'[0.8 0.8 0.8]'};
	{'Blue'},         {'Blue'},         {'Blue'},         {'Blue'},          {'Blue'}];

% The column widths, worked out as the table printer does (the color word
% of the first style is counted, as it always was), and the table's width
numChars = fcn_INTERNAL_columnWidths(cellArray, columnTitles, {'%s','%s','%s','Green %s','Red %s'});
numCols = length(numChars);
tableWidth = sum(numChars) + numCols - 1; % each column is followed by one space

screenLines = struct('Text', {}, 'Pieces', {});

% The name of the calling script, in bold blue
screenLines = fcn_INTERNAL_addScreenLine(screenLines, {cat(2, callingFunctionName, ' '), '*blue'});

% Header lines (W023), then a blank line
if ~isempty(menuHeaderLines)
	screenLines = fcn_INTERNAL_addTextLines(screenLines, fcn_INTERNAL_wrapLines(menuHeaderLines, tableWidth), 'Blue');
	screenLines = fcn_INTERNAL_addScreenLine(screenLines, cell(0,2));
end

% Column titles, plain
pieces = cell(numCols, 2);
for jth_col = 1:numCols
	pieces(jth_col, :) = {cat(2, fcn_DebugTools_debugPrintStringToNCharacters(columnTitles{jth_col}, numChars(jth_col)), ' '), ''};
end
screenLines = fcn_INTERNAL_addScreenLine(screenLines, pieces);

% The rows, each cell cut or padded to its column's width, with the full-
% width breaks (W023) placed after the row they follow (0 = after the titles)
numRows = size(cellArray, 1);
for ith_row = 0:numRows
	if ith_row > 0
		pieces = cell(numCols, 2);
		for jth_col = 1:numCols
			cellText = sprintf('%s', cellArray{ith_row, jth_col});
			fixedText = fcn_DebugTools_debugPrintStringToNCharacters(cellText, numChars(jth_col));
			pieces(jth_col, :) = {cat(2, fixedText, ' '), styleColors{printStyle(ith_row), jth_col}};
		end
		screenLines = fcn_INTERNAL_addScreenLine(screenLines, pieces);
	end
	for ith_break = 1:numel(fullWidthBreaks)
		if fullWidthBreaks(ith_break).AfterRow == ith_row
			screenLines = fcn_INTERNAL_addScreenLine(screenLines, cell(0,2));
			screenLines = fcn_INTERNAL_addTextLines(screenLines, fcn_INTERNAL_wrapLines(fullWidthBreaks(ith_break).Lines, tableWidth), 'Blue');
			screenLines = fcn_INTERNAL_addScreenLine(screenLines, cell(0,2));
		end
	end
end

end % Ends fcn_INTERNAL_buildScreen

%% fcn_INTERNAL_addScreenLine
function screenLines = fcn_INTERNAL_addScreenLine(screenLines, pieces)
% Adds one line to a screen. pieces has one row per piece: its text and its
% color ('' for plain). No pieces is a blank line.
newLine.Text = strjoin(pieces(:,1)', '');
newLine.Pieces = pieces;
screenLines(end+1, 1) = newLine;
end % Ends fcn_INTERNAL_addScreenLine

%% fcn_INTERNAL_addTextLines
function screenLines = fcn_INTERNAL_addTextLines(screenLines, lines, color)
% Adds lines of header or break text, each one piece in one color; an
% empty line is a blank line
for ith_line = 1:numel(lines)
	if isempty(lines{ith_line})
		screenLines = fcn_INTERNAL_addScreenLine(screenLines, cell(0,2));
	else
		screenLines = fcn_INTERNAL_addScreenLine(screenLines, {lines{ith_line}, color});
	end
end
end % Ends fcn_INTERNAL_addTextLines

%% fcn_INTERNAL_printScreen
function fcn_INTERNAL_printScreen(screenLines)
% Prints a screen built by fcn_INTERNAL_buildScreen. Every piece is passed
% to fprintf or cprintf as a value, never as a format, so a '%' or '\' in a
% question, answer, header or break prints as typed.
for ith_line = 1:numel(screenLines)
	pieces = screenLines(ith_line).Pieces;
	if isempty(pieces)
		% A blank line
		fprintf(1, '\n');
	elseif size(pieces, 1) == 1 && ~isempty(pieces{1,2})
		% One colored piece (the script's name, a header or break line)
		fcn_DebugTools_cprintf(pieces{1,2}, '%s\n', pieces{1,1});
	else
		% A table line: each cell in its own color, then the line's end
		for ith_piece = 1:size(pieces, 1)
			if isempty(pieces{ith_piece, 2})
				fprintf(1, '%s', pieces{ith_piece, 1});
			else
				fcn_DebugTools_cprintf(pieces{ith_piece, 2}, '%s', pieces{ith_piece, 1});
			end
		end
		fprintf(1, '\n');
	end
end
end % Ends fcn_INTERNAL_printScreen

%% fcn_INTERNAL_columnWidths
function numChars = fcn_INTERNAL_columnWidths(cellArray, header_strings, firstRowFormats)
% Each column's width, worked out as fcn_DebugTools_debugPrintTableToNCharacters
% does for a width of -1: the longest entry, printed with the first row's
% format (color word included), plus one space; at least the title plus one.
numCols = length(header_strings);
numChars = cellfun(@(x) size(x,2), header_strings) + 1;
for ith_row = 1:size(cellArray,1)
	for jth_col = 1:numCols
		thisText = sprintf(firstRowFormats{jth_col}, cellArray{ith_row, jth_col});
		numChars(jth_col) = max(numChars(jth_col), length(thisText) + 1);
	end
end
end % Ends fcn_INTERNAL_columnWidths

%% fcn_INTERNAL_menuHeaderLines
function menuHeaderLines = fcn_INTERNAL_menuHeaderLines(selections)
% The MenuHeader lines of selections(1), not yet wrapped (none if no field)
menuHeaderLines = cell(0,1);
if isfield(selections, 'MenuHeader') && ~isempty(selections(1).MenuHeader)
	menuHeaderLines = fcn_INTERNAL_textToLines(selections(1).MenuHeader);
end
end % Ends fcn_INTERNAL_menuHeaderLines

%% fcn_INTERNAL_breakForRow
function [flagHasBreak, breakLines, wrapMode] = fcn_INTERNAL_breakForRow(selections, rowIndex)
% The question break before this row, if any. A break with no lines
% (BreakBefore = true) is a blank gap.
flagHasBreak = false;
breakLines = cell(0,1);
wrapMode = 'question';
if ~isfield(selections, 'BreakBefore')
	return
end
breakValue = selections(rowIndex).BreakBefore;
if isempty(breakValue)
	return
end
if islogical(breakValue) || isnumeric(breakValue)
	flagHasBreak = logical(breakValue);
	return
end
flagHasBreak = true;
breakLines = fcn_INTERNAL_textToLines(breakValue);
if isfield(selections, 'BreakWrap') && ~isempty(selections(rowIndex).BreakWrap)
	wrapMode = lower(char(selections(rowIndex).BreakWrap));
end
end % Ends fcn_INTERNAL_breakForRow

%% fcn_INTERNAL_textToLines
function lines = fcn_INTERNAL_textToLines(textValue)
% Text (one paragraph) or a cell array (one entry per line) as a column of
% lines. As in a question's Text, '\n' typed in the text starts a new line.
if ischar(textValue) || isstring(textValue)
	textValue = cellstr(textValue);
end
lines = cell(0,1);
for ith_entry = 1:numel(textValue)
	thisText = char(textValue{ith_entry});
	if isempty(thisText)
		lines{end+1,1} = ''; %#ok<AGROW>
	else
		theseLines = split(thisText, '\n');
		lines = [lines; theseLines(:)]; %#ok<AGROW>
	end
end
end % Ends fcn_INTERNAL_textToLines

%% fcn_INTERNAL_wrapLines
function wrappedLines = fcn_INTERNAL_wrapLines(lines, wrapLength)
% Wraps each line at wrapLength characters (fcn_DebugTools_wrapLongText);
% blank lines stay blank
wrappedLines = cell(0,1);
for ith_line = 1:numel(lines)
	if isempty(strtrim(lines{ith_line}))
		wrappedLines{end+1,1} = ''; %#ok<AGROW>
	else
		thisWrappedText = fcn_DebugTools_wrapLongText(lines{ith_line}, wrapLength);
		theseLines = split(thisWrappedText, '\n');
		wrappedLines = [wrappedLines; deblank(theseLines(:))]; %#ok<AGROW>
	end
end
end % Ends fcn_INTERNAL_wrapLines

%% fcn_INTERNAL_checkHeaderAndBreakFields
function fcn_INTERNAL_checkHeaderAndBreakFields(selections)
% Stops with a clear message if MenuHeader, BreakBefore or BreakWrap holds
% something the menu cannot print (W023)
if isfield(selections, 'MenuHeader') && ~isempty(selections(1).MenuHeader) ...
		&& ~fcn_INTERNAL_isText(selections(1).MenuHeader)
	error('DebugTools:menuManageSelections:badMenuHeader', ...
		'selections(1).MenuHeader must be text, or a cell array of text with one entry per line.');
end
for ith_row = 1:length(selections)
	if isfield(selections, 'BreakBefore')
		breakValue = selections(ith_row).BreakBefore;
		flagIsGap = (islogical(breakValue) || isnumeric(breakValue)) && isscalar(breakValue);
		if ~isempty(breakValue) && ~flagIsGap && ~fcn_INTERNAL_isText(breakValue)
			error('DebugTools:menuManageSelections:badBreakBefore', ...
				'selections(%.0f).BreakBefore must be true (a blank gap), text, or a cell array of text with one entry per line.', ith_row);
		end
	end
	if isfield(selections, 'BreakWrap')
		wrapValue = selections(ith_row).BreakWrap;
		if ~isempty(wrapValue) && ~(fcn_INTERNAL_isText(wrapValue) && ~iscell(wrapValue) ...
				&& any(strcmpi(char(wrapValue), {'question', 'full'})))
			error('DebugTools:menuManageSelections:badBreakWrap', ...
				'selections(%.0f).BreakWrap must be ''question'' (wrap in the question column) or ''full'' (wrap across the table).', ith_row);
		end
	end
end
end % Ends fcn_INTERNAL_checkHeaderAndBreakFields

%% fcn_INTERNAL_isText
function flagIsText = fcn_INTERNAL_isText(value)
% True for a character row, a string, or a cell array of either
if ischar(value)
	flagIsText = isrow(value);
elseif isstring(value)
	flagIsText = true;
elseif iscell(value)
	flagIsText = all(cellfun(@(x) (ischar(x) && (isrow(x) || isempty(x))) || (isstring(x) && isscalar(x)), value));
else
	flagIsText = false;
end
end % Ends fcn_INTERNAL_isText

%% fcn_INTERNAL_setAllowableMenuOptions
function [allowableOptions, associatedIndices] = fcn_INTERNAL_setAllowableMenuOptions(selections)

allowableOptions = cell(1,1);
associatedIndices = [];
numOptions = 0;
for ith_selection = 1:length(selections)
	if selections(ith_selection).isAllowableMenuOption
		thisOption = selections(ith_selection).MenuChar;
		numOptions = numOptions+1;
		allowableOptions{numOptions,1} = thisOption;
		associatedIndices(numOptions,1) = ith_selection; %#ok<AGROW>
	end
end

end % Ends fcn_INTERNAL_setAllowableMenuOptions


%% fcn_INTERNAL_showSelection
function fcn_INTERNAL_showSelection(parsingChoice,thisChoice)
if strcmp(parsingChoice,thisChoice)
	fprintf(1,'SELECTED--->');
else
	fprintf(1,'            ');
end
end % Ends fcn_INTERNAL_showSelection


%% fcn_INTERNAL_menuVerifyChoice
function flagVerified = fcn_INTERNAL_menuVerifyChoice(inputToVerify, typeTest, typeTestOptions, allowableRange)
try
	if ~isempty(typeTestOptions)
		fcn_DebugTools_checkInputsToFunctions(inputToVerify, typeTest, typeTestOptions);
	else
		fcn_DebugTools_checkInputsToFunctions(inputToVerify, typeTest);
	end

	flagVerified = true;

	if ~isempty(allowableRange)
		if inputToVerify<allowableRange(1) || inputToVerify>allowableRange(2)
			if contains(typeTest,'integer')
				fprintf(1,'The answer is outside the allowable range of: %.0f to %.0f.\n',allowableRange(1), allowableRange(2));
			else
				fprintf(1,'The answer is outside the allowable range of: %.2f to %.2f.\n',allowableRange(1), allowableRange(2));
			end
			flagVerified = false;
		end
	end

catch
	flagVerified = false;
end
end % Ends fcn_INTERNAL_menuVerifyChoice

%% fcn_INTERNAL_enterData
function [answers, numBadOptionInputs, flag_exitMain, selections] = fcn_INTERNAL_enterData(answers, selections, selectedOptionCharacters, numBadOptionInputs)
flag_exitMain = 0;


selectedRow = [];
for ith_selection = 1:length(selections)
	if strcmp(selections(ith_selection).MenuChar,selectedOptionCharacters)
		selectedRow = ith_selection;
		break;
	end
end

if isempty(selectedRow)
	error('Unable to match selection: %s to list of selections', selectedOptionCharacters);
end

optionChoice = fcn_INTERNAL_getInput(sprintf('What answer do you wish to give to this question? [default = (h) which opens help]:'));
if isempty(optionChoice) || strcmpi(optionChoice,'h')

	if ~isempty(selections(selectedRow).FunctionMore)
		fprintf(1,'Launching help function for this question:\n');
		commandToEval = selections(selectedRow).FunctionMore;
		responses = answers; %#ok<NASGU> % W031: help code may read either name
		if ischar(commandToEval)
			commandToRun = sprintf(commandToEval);
			eval(commandToRun);
		elseif iscell(commandToEval)
			for ith_cell = 1:length(commandToEval)
				commandToRun = sprintf(commandToEval{ith_cell});
				eval(commandToRun);
			end
		else
			error('Unrecognized type found in selections(actualIndex).MenuChar');
		end
	else
		fprintf(1,'Unfortunately, there is no help function for this question.\n');
	end
	fprintf(1,'Hit any key to continue.\n');
	pause;
else
	% Convert data
	if ~isempty(selections(selectedRow).AnswerConversionFunction)
		optionChoice = feval(selections(selectedRow).AnswerConversionFunction, optionChoice);
	end

	% Check if good
	if isfield(selections, 'AnswerAllowableRange') && ~isempty(selections(selectedRow).AnswerAllowableRange)
		flagPassed = fcn_INTERNAL_menuVerifyChoice(optionChoice, ...
			selections(selectedRow).AnswerType, ...
			selections(selectedRow).AnswerTypeOptions, ...
			selections(selectedRow).AnswerAllowableRange);
	else
		flagPassed = fcn_INTERNAL_menuVerifyChoice(optionChoice, selections(selectedRow).AnswerType, selections(selectedRow).AnswerTypeOptions,[]);
	end

	if ~flagPassed
		numBadOptionInputs = numBadOptionInputs + 1;
		if numBadOptionInputs>3
			fprintf(1,'Too many failed inputs: %.0f of 3 allowed. Exiting.\n',numBadOptionInputs);
			flag_exitMain = 1;
		else
			fprintf(1,'Unrecognized or unallowed option: %0.f. Try again (try %.0f of 3) \n ', optionChoice, numBadOptionInputs);
		end
		fprintf(1,'Hit any key to continue.\n');
		pause;
	else
		answers{selectedRow} = sprintf(selections(selectedRow).AnswerPrintFormat,optionChoice);
	end
end


end % Ends fcn_INTERNAL_enterData

%% fcn_INTERNAL_mergeResponses
function answers = fcn_INTERNAL_mergeResponses(answersBefore, answers, responses)
% The code strings the menu runs see the answers under two names (W031,
% D078): answers (the original name, which keeps working) and responses
% (the same value, a name that does not read as personal data). After a
% string runs, keep whichever name it changed. If it changed both, the
% original name, answers, wins. A responses that is not a cell array of
% the same size is the caller's own variable, and is left alone.
if isequal(answers, answersBefore) && ~isequal(responses, answersBefore) ...
		&& iscell(responses) && isequal(size(responses), size(answersBefore))
	answers = responses;
end
end % Ends fcn_INTERNAL_mergeResponses

%% fcn_INTERNAL_gradeAnswers
function percentCorrectHash = fcn_INTERNAL_gradeAnswers(answers, selections) %#ok<STOUT>


totalGrade = 0; %#ok<NASGU>
for ith_selection = 1:length(selections)
	if strcmp(selections(ith_selection).MenuChar,selectedOptionCharacters)
		selectedRow = ith_selection;
		break;
	end
end

if isempty(selectedRow)
	error('Unable to match selection: %s to list of selections', selectedOptionCharacters);
end

numBadOptionInputs = 0;

optionChoice = fcn_INTERNAL_getInput(sprintf('What answer do you wish to give to this question? [default = (h) which opens help]:'));
if isempty(optionChoice) || strcmpi(optionChoice,'h')

	if ~isempty(selections(selectedRow).FunctionMore)
		fprintf(1,'Launching help function for this question:\n');
		commandToEval = selections(selectedRow).FunctionMore;
		if ischar(commandToEval)
			commandToRun = sprintf(commandToEval);
			eval(commandToRun);
		elseif iscell(commandToEval)
			for ith_cell = 1:length(commandToEval)
				commandToRun = sprintf(commandToEval{ith_cell});
				eval(commandToRun);
			end
		else
			error('Unrecognized type found in selections(actualIndex).MenuChar');
		end
	else
		fprintf(1,'Unfortunately, there is no help function for this question.\n');
	end
	fprintf(1,'Hit any key to continue.\n');
	pause;
else
	% Convert data
	if ~isempty(selections(selectedRow).AnswerConversionFunction)
		optionChoice = feval(selections(selectedRow).AnswerConversionFunction, optionChoice);
	end

	% Check if good
	if isfield(selections, 'AnswerAllowableRange') && ~isempty(selections(selectedRow).AnswerAllowableRange)
		flagPassed = fcn_INTERNAL_menuVerifyChoice(optionChoice, ...
			selections(selectedRow).AnswerType, ...
			selections(selectedRow).AnswerTypeOptions, ...
			selections(selectedRow).AnswerAllowableRange);
	else
		flagPassed = fcn_INTERNAL_menuVerifyChoice(optionChoice, selections(selectedRow).AnswerType, selections(selectedRow).AnswerTypeOptions,[]);
	end


	if ~flagPassed
		numBadOptionInputs = numBadOptionInputs + 1; 
		if numBadOptionInputs>3
			fprintf(1,'Too many failed inputs: %.0f of 3 allowed. Exiting.\n',numBadOptionInputs);
			flag_exitMain = 1; %#ok<NASGU>
		else
			fprintf(1,'Unrecognized or unallowed option: %0.f. Try again (try %.0f of 3) \n ', optionChoice, numBadOptionInputs);
		end
		fprintf(1,'Hit any key to continue.\n');
		pause;
	else
		answers{selectedRow} = sprintf(selections(selectedRow).AnswerPrintFormat,optionChoice); %#ok<NASGU>
	end
end


end % Ends fcn_INTERNAL_gradeAnswers

%% fcn_INTERNAL_prepDataForSave
function answers = fcn_INTERNAL_prepDataForSave(answers)
fileName = sprintf('Week1_HW1Answers_%s.mat',answers{1});
save(fileName,'answers');
fprintf(1,['\nThe file: \n' ...
	'\t%s\n' ...
	'was just created.\n'],fileName);
fprintf(1,'You must manually copy this file into the OneDrive folder shared with you.\nThis is to force the user to check that files were created and uploaded, before exiting.\n');
fprintf(1,'Hit any key to continue.\n');
pause;
answers{end-1} = 'SUBMITTED';
end % Ends fcn_INTERNAL_prepDataForSave

%% fcn_INTERNAL_getInput
function userText = fcn_INTERNAL_getInput(promptText)
% Every prompt of the menu comes here (W022). With scripted answers set in
% MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (separated by '|'), the next answer
% is taken from that list, printed, and removed from the list, so the
% next prompt (in this menu, or in a menu opened by one of its lines)
% gets the one after it. Otherwise a person types the answer.
%
% Two markers stand in for list states that an empty text cannot show
% (an empty environment variable means "no list"):
markerNoneLeft  = '<no scripted answers left>';
markerOneEnter  = '<one scripted Enter left>';

responsesText = getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES');
if isempty(responsesText)
	% A person answers
	if fcn_INTERNAL_isBatchMATLAB()
		error('DebugTools:menuManageSelections:needsPerson', ...
			['This menu needs a person to type answers, and this MATLAB was started with -batch. ' ...
			'For a test, list the answers first, for example: setenv(''MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'',''1|7|q'')']);
	end
	userText = input(promptText,'s');
else
	% A scripted answer
	if strcmp(responsesText, markerNoneLeft)
		error('DebugTools:menuManageSelections:outOfResponses', ...
			['The scripted answers in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES ran out at the prompt: %s\n' ...
			'(Clear the list with setenv(''MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'','''') to answer by hand.)'], promptText);
	end
	if strcmp(responsesText, markerOneEnter)
		responses = {''};
	else
		responses = strsplit(responsesText, '|', 'CollapseDelimiters', false);
	end
	userText = responses{1};

	% Store what is left
	remainingResponses = responses(2:end);
	if isempty(remainingResponses)
		remainingText = markerNoneLeft;
	elseif isscalar(remainingResponses) && isempty(remainingResponses{1})
		remainingText = markerOneEnter;
	else
		remainingText = strjoin(remainingResponses, '|');
	end
	setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES', remainingText);

	% Show the prompt and its answer, as a person would see them
	fprintf(1,'%s%s   (scripted answer)\n', promptText, userText);
end
end % Ends fcn_INTERNAL_getInput

%% fcn_INTERNAL_isBatchMATLAB
function flagIsBatch = fcn_INTERNAL_isBatchMATLAB()
% True when MATLAB was started with -batch, where nobody can type
try
	flagIsBatch = batchStartupOptionUsed;
catch
	% (batchStartupOptionUsed is in MATLAB R2019a and later)
	flagIsBatch = false;
end
end % Ends fcn_INTERNAL_isBatchMATLAB

%% fcn_INTERNAL_defaultWhenDone
function defaultChoice = fcn_INTERNAL_defaultWhenDone(selections)
% The menu character Enter picks once every numbered question has an
% answer: the line marked IsDefaultWhenDone, else the line marked
% IsSubmit, else 's' (the behavior before W022)
defaultChoice = 's';
markedRow = [];
if isfield(selections, 'IsDefaultWhenDone')
	markedRow = find(arrayfun(@(thisRow) isequal(thisRow.IsDefaultWhenDone, true), selections), 1);
end
if isempty(markedRow) && isfield(selections, 'IsSubmit')
	markedRow = find(arrayfun(@(thisRow) isequal(thisRow.IsSubmit, true), selections), 1);
end
if ~isempty(markedRow)
	defaultChoice = selections(markedRow).MenuChar;
end
end % Ends fcn_INTERNAL_defaultWhenDone

%% fcn_INTERNAL_isSubmitChoice
function flagIsSubmit = fcn_INTERNAL_isSubmitChoice(selections, menuChoice, allowableOptions, associatedIndices)
% Is the chosen line the submit line? If selections has an IsSubmit
% field, only lines marked true are; if not, the line typed as 's' is
% (the behavior before W022). menuChoice is already known to be one of
% allowableOptions.
if isfield(selections, 'IsSubmit')
	firstMatch = find(strcmpi(menuChoice, allowableOptions), 1);
	chosenRow = associatedIndices(firstMatch, 1);
	flagIsSubmit = isequal(selections(chosenRow).IsSubmit, true);
else
	flagIsSubmit = strcmpi(menuChoice, 's');
end
end % Ends fcn_INTERNAL_isSubmitChoice
