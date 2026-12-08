function [flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, varargin)
%fcn_DebugTools_queryNumberRange
% queries the user to select a number based on a flag vector, and
% optionally can confirm the selection is valid if user selects a number
% range that overlaps indicies where a flag value is equal to 1
%
% FORMAT:
%
%      [flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, (queryEndString), (flag_confirmOverwrite), (directory_filelist), (fid))
%
% INPUTS:
%
%      flags_toCheck: a list of flags, either 1 or 0, that indicate that
%      the number is either "done" (value = 1) or "not done" (value = 0).
%      The query defaults to the first "not done" value (the first 0).
%      Then, based on the user's entry, the query defaults to
%      subsequent-to-start last "not done" or 0 value in flags_toCheck. For
%      example, if flags_toCheck = [1 1 0 0 0 1 1 0 0 1], then the default start
%      index will be 3 as this is the first index in flags_toCheck where a
%      0 appears. If the user however selects a starting index of 6, then
%      the prompt will give a default ending index of 9, as this is the
%      last 0 value to appear after the 6 index.
%
%      (OPTIONAL INPUTS)
%
%      queryEndString: a string that appears at the end of the number query
%      given at each prompt, filled in as the XXX in the form:
%      "What is the starting numberXXXXX?". For example, if some enters:
%      " of the file(s) to parse", then the prompt will be:
%      "What is the starting number of the file(s) to parse?". Default is
%      empty.
%
%      flag_confirmOverwrite: set to 1 to force the user to confirm
%      "overwrite" if the user selects a number range such that it overlaps
%      with one of the indicies where flags_toCheck is 1. Or, set to 0 to
%      skip this checking.  Default is 1
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. This is used to show which files corresponding to
%      flags_toCheck will be overwritten. A typical output can be generated
%      using: directory_filelist =
%      fcn_DebugTools_listDirectoryContents({cd});
%
%      fid: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      flag_keepGoing: outputs a 1 if user accepts, 0 otherwise
%
%      indiciesSelected: the user-selected indicies from the list
%
% DEPENDENCIES:
%
%      fcn_DebugTools_getTypedInput
%      fcn_DebugTools_printDirectoryListing (only with directory_filelist)
%
%      SCRIPTED ANSWERS, so a test can run with no person: list them
%      first, e.g. setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','s|6|p|y')
%      (start at 6, proceed, accept the overwrite), and clear the list
%      after with setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','').
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_queryNumberRange
%     for a full test suite.
%
% This function was written on 2024_10_24 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, copying out of DataClean library
% 
% 2024_12_18 by Sean Brennan, sbrennan@psu.edu
% - added "all" option
% - changed starting and ending index outputs to indicies_selected
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Every answer is read with fcn_DebugTools_getTypedInput (W025), so a
%   % test can answer from MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES. With no
%   % list set, a person types as before.
% - getTypedInput is called with CallerName=... (Name=Value, Q102: A)
% - BUG FIX (B014): a call with exactly three inputs stopped with "Index
%   % exceeds the number of array elements": the directory_filelist check
%   % ran for 3 inputs and read a 4th that was not given.

% TO-DO:
% 
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
flag_max_speed = 0;
if (nargin==5 && isequal(varargin{end},-1))
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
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

if (0 == flag_max_speed)
    if flag_check_inputs == 1
        % Are there the right number of inputs?
        narginchk(1,5);

    end
end

% Does user want to specify queryEndString?
queryEndString = ''; % Default is empty
if (2 <= nargin)
    temp = varargin{1};
    if ~isempty(temp)
        queryEndString = temp;
    end
end

% Does user want to specify flag_confirmOverwrite?
flag_confirmOverwrite = 1; % Default is empty
if (3 <= nargin)
    temp = varargin{2};
    if ~isempty(temp)
        flag_confirmOverwrite = temp;
    end
end


% Does user want to specify directory_filelist? (the 4th input; B014: this
% read varargin{3} when only 3 inputs were given)
directory_filelist = []; % Default is empty
if (4 <= nargin)
    temp = varargin{3};
    if ~isempty(temp)
        directory_filelist = temp;
        if (0 == flag_max_speed)
            if flag_check_inputs == 1
                if length(directory_filelist)~=length(flags_toCheck)
                    error('Directory length should match flags_toCheck');
                end
            end
        end
    end
end


% Does user want to specify fid?
fid = 0; % Default is to NOT print to console
if (0 == flag_max_speed) && (5 <= nargin)
    temp = varargin{end};
    if ~isempty(temp)
        fid = temp;
    end
end

flag_do_plots = 0; %#ok<NASGU> % Nothing to plot


%% Main code starts here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Nflags = length(flags_toCheck);

%%% What numbers of files to parse?

flag_keepGoing = 0;

defaultStartIndex = find(flags_toCheck==0,1);
if isempty(defaultStartIndex)
    defaultStartIndex = 1;
end

defaultEndIndex = fcn_INTERNAL_calcDefaultEndIndex(flags_toCheck,defaultStartIndex);

% Fill in default output
indiciesSelected = [];

% Get user's choice 
flag_goodReply = 0;
warningCount = 0;
while (0==flag_goodReply)
    fprintf(1,'\nSelect from the following:\n');
    fprintf(1,'\t S: Change the (S)tarting index from: %.0f\n', defaultStartIndex);
    fprintf(1,'\t E: Change the (E)nding index from:   %.0f\n', defaultEndIndex);
    fprintf(1,'\t P: (P)roceed using the above starting/ending indicies. \n');
    fprintf(1,'\t A: Select (A)ll available indicies and proceed. \n');
    fprintf(1,'\t Q: (Q)uit without proceeding. \n');
    queryString = sprintf('Which of the above would you like to change? [default = exit]:');
    choiceString = fcn_DebugTools_getTypedInput(queryString, CallerName='queryNumberRange');
    if isempty(choiceString) || strcmpi(choiceString,'q')
        % User wants to quit
        
        flag_goodReply = 1;
        flag_keepGoing = 0;        
    elseif strcmpi(choiceString,'s')
        % Fill in starting index

        [defaultStartIndex, flag_keepGoing] = fcn_INTERNAL_getStartingNumber(queryEndString,defaultStartIndex, Nflags);
        if defaultEndIndex<defaultStartIndex
            defaultEndIndex = fcn_INTERNAL_calcDefaultEndIndex(flags_toCheck,defaultStartIndex);
        end
         

    elseif strcmpi(choiceString,'e')       
        % Fill in ending index

        [defaultEndIndex, flag_keepGoing] = fcn_INTERNAL_getEndingNumber(queryEndString,defaultEndIndex, defaultStartIndex, Nflags);
        if defaultEndIndex<defaultStartIndex
            defaultStartIndex = defaultEndIndex;
        end

   elseif strcmpi(choiceString,'a')
        % Select all available indicies

  
        indiciesSelected = find(flags_toCheck==0);
        flag_goodReply = 1;
        flag_keepGoing = 1;

   elseif strcmpi(choiceString,'p')

        % Proceed with the starting and ending index range
        indiciesSelected = (defaultStartIndex:defaultEndIndex);
        flag_goodReply = 1;
        flag_keepGoing = 1;


    else
        % Bad input
        warningCount = warningCount+1;
        
        if warningCount>3
            warning('Too many warnings - exiting process');
            flag_goodReply = 1;
            flag_keepGoing = 0;
        else
            warning('Invalid input detected: %s (warning %.0d of 3, after 3 will exit)', choiceString, warningCount);
        end
    end
end


    



%%% Make sure there are no overwritten files?
if 1==flag_keepGoing && 0~=flag_confirmOverwrite

    % Initialize the flag to "fail" mode, to force exit if something goes
    % wrong
    flag_keepGoing = 0;
 
    % Check if the flags_toCheck are all zero for the selected indicies. If
    % so, no need to check the files for overwrite
    if ~any(flags_toCheck(indiciesSelected,1))
        % No overwrite can occur
        flag_keepGoing = 1;
    else
        % Overwrite might occur!
        % Show which flags will be lost?
        overwrittenIndicies = indiciesSelected(flags_toCheck(indiciesSelected)==1);
        if ~isempty(directory_filelist)
            fcn_DebugTools_printDirectoryListing(directory_filelist(overwrittenIndicies), ('THE FOLLOWING PREVIOUSLY PROCESSED FILES MAY BE OVERWRITTEN:'), ([]), (1));
        else
            fprintf(1,'THE FOLLOWING MAY BE OVERWRITTEN:\n');
            for ith_overwritten = 1:length(overwrittenIndicies)
                fprintf(1,'\tIndex: %.0d\n',overwrittenIndicies(ith_overwritten));
            end
        end
        flag_goodReply = 0;
        while 0==flag_goodReply
            acceptOverwriteString = fcn_DebugTools_getTypedInput('Is this acceptable (you MUST type "Y" or "y" to continue)? Y/N [N]:', CallerName='queryNumberRange');
            if isempty(acceptOverwriteString)
                flag_goodReply = 1;
            else
                acceptOverwriteString = lower(acceptOverwriteString);
                if isscalar(acceptOverwriteString) && (strcmp(acceptOverwriteString,'n')||strcmp(acceptOverwriteString,'y'))
                    flag_goodReply = 1;
                end
                if strcmp(acceptOverwriteString,'y')
                    flag_keepGoing = 1;
                end

            end
        end
    end
end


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
if (1==fid)

    % Nothing to do here

end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function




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

%% fcn_INTERNAL_calcDefaultEndIndex
function defaultEndIndex = fcn_INTERNAL_calcDefaultEndIndex(flags_toCheck,startingIndex)
% Finds the last zero value in flags_toCheck after the startingIndex

Nflags = length(flags_toCheck(:,1));

% Set all search area up to the start index to zero, forcing the next
% search to start after that point
tempSearchFlags = flags_toCheck;
tempSearchFlags(1:startingIndex,1) = 0;

firstParsedIndex = find(tempSearchFlags==1,1);
if isempty(firstParsedIndex)
    defaultEndIndex = Nflags;
else
    defaultEndIndex = firstParsedIndex-1;
end
end % Ends fcn_INTERNAL_calcDefaultEndIndex


%% fcn_INTERNAL_getStartingNumber
function [startingIndex, flag_keepGoing] = fcn_INTERNAL_getStartingNumber(queryEndString,defaultStartIndex, Nflags)
% Get user's inputs for starting number
flag_goodReply = 0;
warningCount = 0;
while (0==flag_goodReply)
    queryString = sprintf('What is the desired starting index%s? [default = %.0d]:', queryEndString, defaultStartIndex);
    startingNumberString = fcn_DebugTools_getTypedInput(queryString, CallerName='queryNumberRange');
    startingIndex = str2double(startingNumberString);
    if isempty(startingNumberString)
        startingIndex = defaultStartIndex;
        flag_goodReply = 1;
        flag_keepGoing = 1;

    elseif ~isnan(startingIndex) && (startingIndex>=1) && (startingIndex<=Nflags) && (round(startingIndex)==startingIndex)
        % Starting index is not a character, in index range, and not a
        % weird float
        flag_goodReply = 1;
        flag_keepGoing = 1;

    else
        warningCount = warningCount+1;
        if warningCount>3
            warning('Too many warnings - exiting process');
            flag_goodReply = 1;
            flag_keepGoing = 0;
        else
            warning('Invalid input detected: %s (warning %.0d of 3, after 3 will exit)', startingNumberString, warningCount);
        end
    end
end

end % Ends fcn_INTERNAL_getStartingNumber


%% fcn_INTERNAL_getEndingNumber
function [endingIndex, flag_keepGoing] = fcn_INTERNAL_getEndingNumber(queryEndString,defaultEndIndex, startingIndex, Nflags)


flag_keepGoing = 0;

% Get user's inputs for ending number
flag_goodReply = 0;
warningCount = 0;
while (0==flag_goodReply)
    queryString = sprintf('What is the ending number%s? [default = %.0d]:', queryEndString, defaultEndIndex);
    endingNumberString = fcn_DebugTools_getTypedInput(queryString, CallerName='queryNumberRange');
    endingIndex = str2double(endingNumberString);
    if isempty(endingNumberString)
        endingIndex = defaultEndIndex;
        flag_goodReply = 1;
        flag_keepGoing = 1;
    elseif ~isnan(endingIndex) && (endingIndex>=startingIndex) && (endingIndex<=Nflags) && (round(endingIndex)==endingIndex)
        % endingIndex is not a character, in index range, and not a
        % weird float
        flag_goodReply = 1;
        flag_keepGoing = 1;
    else
        warningCount = warningCount+1;
        if warningCount>3
            warning('Too many warnings - exiting process');
            flag_goodReply = 1;
            flag_keepGoing = 0;
        else
            warning('Invalid input detected: %s (warning %.0d of 3, after 3 will exit)', endingNumberString, warningCount);
        end
    end
end

end % Ends fcn_INTERNAL_getEndingNumber