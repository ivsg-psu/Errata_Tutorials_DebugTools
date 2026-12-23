function [flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, queryEndString, flag_confirmOverwrite, directory_filelist, fid, options)
%fcn_DebugTools_queryNumberRange
% queries the user to select a number based on a flag vector, and
% optionally can confirm the selection is valid if user selects a number
% range that overlaps indicies where a flag value is equal to 1
%
% FORMAT:
%
%      [flag_keepGoing, indiciesSelected] = fcn_DebugTools_queryNumberRange(flags_toCheck, ...
%          (QueryEndString=queryEndString), (FlagConfirmOverwrite=flag_confirmOverwrite), ...
%          (DirectoryFilelist=directory_filelist), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs, in any order. Any
%      option not given takes its default. The older positional form,
%      fcn_DebugTools_queryNumberRange(flags_toCheck, (queryEndString),
%      (flag_confirmOverwrite), (directory_filelist), (fid)), still works,
%      for existing callers.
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
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      QueryEndString: a string that appears at the end of the number query
%      given at each prompt, filled in as the XXX in the form:
%      "What is the starting numberXXXXX?". For example, if some enters:
%      " of the file(s) to parse", then the prompt will be:
%      "What is the starting number of the file(s) to parse?". Default is
%      empty.
%
%      FlagConfirmOverwrite: set to 1 to force the user to confirm
%      "overwrite" if the user selects a number range such that it overlaps
%      with one of the indicies where flags_toCheck is 1. Or, set to 0 to
%      skip this checking.  Default is 1
%
%      DirectoryFilelist: a structure array that is the output of a
%      "dir" command. This is used to show which files corresponding to
%      flags_toCheck will be overwritten. A typical output can be generated
%      using: directory_filelist =
%      dir(fullfile(cd,'**','*.*'));
%
%      FID: the fileID where to print. Default is 0, to NOT print results to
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
%
% IVSG template: function v1.0 (2026-11-29)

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
% - In fcn_DebugTools_queryNumberRange
%   % * Both-form inputs (W026, KIT-D031): QueryEndString,
%   %   % FlagConfirmOverwrite, DirectoryFilelist and FID may be given as
%   %   % Name=Value options; the old positional inputs still work. Giving
%   %   % one input both ways is an error
%   %   % (DebugTools:queryNumberRange:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * An option name with no value (a lone 'FID') stops with an error
%   %   % (DebugTools:queryNumberRange:nameWithoutValue) instead of being
%   %   % used as the query text; FlagConfirmOverwrite must be 0 or 1
%   %   % (DebugTools:queryNumberRange:badFlag), which also catches most
%   %   % misspelled option names, such as Color=5
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_queryNumberRange (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_queryNumberRange (W055)
%   % * Header: the example listing uses MATLAB's dir. No change to the code

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond the light
% ones below, so it adds little time to each call. The real input checks
% are in the gated section below, which can be skipped with FID=-1.
arguments
    flags_toCheck                                           % 1 = done, 0 = not done
    queryEndString = []                                     % OLD positional form, kept so existing calls still work
    flag_confirmOverwrite {mustBeNumericOrLogical} = []     % OLD positional form
    directory_filelist {mustBeA(directory_filelist,["struct","double"])} = [] % OLD positional form
    fid {mustBeNumeric} = []                                % OLD positional form
    options.QueryEndString = []                             % NEW Name=Value form
    options.FlagConfirmOverwrite {mustBeNumericOrLogical} = [] % NEW Name=Value form
    options.DirectoryFilelist {mustBeA(options.DirectoryFilelist,["struct","double"])} = [] % NEW Name=Value form
    options.FID {mustBeNumeric} = []                        % NEW Name=Value form
    % queryEndString has no validator: it is text. Text that matches an
    % option name and is followed by a value is read as that name; a
    % lone name with no value is caught below. The validators on the
    % later slots stop text (such as a lone 'FID') landing there.
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
queryEndString        = fcn_INTERNAL_mergeForms('QueryEndString',       queryEndString,        options.QueryEndString);
flag_confirmOverwrite = fcn_INTERNAL_mergeForms('FlagConfirmOverwrite', flag_confirmOverwrite, options.FlagConfirmOverwrite);
directory_filelist    = fcn_INTERNAL_mergeForms('DirectoryFilelist',    directory_filelist,    options.DirectoryFilelist);
fid                   = fcn_INTERNAL_mergeForms('FID',                  fid,                   options.FID);

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FID is given a value of -1,
% which is not a valid file ID.
flag_max_speed = 0;
if isequal(fid,-1)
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
        % (The number of inputs is checked by MATLAB, from the arguments
        % block above.)

        % An option name given with no value (such as a lone 'FID') lands
        % in the text slot queryEndString, since MATLAB reads text there as
        % an option name only when a value follows it. Stop with an error.
        optionNames = {'QueryEndString', 'FlagConfirmOverwrite', 'DirectoryFilelist', 'FID'};
        if (ischar(queryEndString) || isstring(queryEndString)) && isscalar(string(queryEndString)) ...
                && strlength(string(queryEndString)) > 0 ...
                && any(startsWith(optionNames, string(queryEndString), 'IgnoreCase', true))
            error('DebugTools:queryNumberRange:nameWithoutValue', ...
                'The option name ''%s'' was given with no value after it. Give it as Name=Value, e.g. FID=1.', ...
                char(queryEndString));
        end

        % FlagConfirmOverwrite is 0 or 1. (This also catches most
        % misspelled option names: Color=5 lands as the text 'Color' and
        % the flag 5.)
        if ~isempty(flag_confirmOverwrite) && ...
                ~(isscalar(flag_confirmOverwrite) && any(double(flag_confirmOverwrite) == [0 1]))
            error('DebugTools:queryNumberRange:badFlag', ...
                'FlagConfirmOverwrite must be 0 or 1, not %s. (Was an option name misspelled?)', ...
                mat2str(flag_confirmOverwrite));
        end
    end
end

% Does user want to specify queryEndString?
if isempty(queryEndString)
    queryEndString = ''; % Default is empty
end

% Does user want to specify flag_confirmOverwrite?
if isempty(flag_confirmOverwrite)
    flag_confirmOverwrite = 1; % Default is to confirm
end

% Does user want to specify directory_filelist? (B014: the check once read
% a 4th input that was not given)
if ~isempty(directory_filelist) && (0 == flag_max_speed) && (flag_check_inputs == 1)
    if length(directory_filelist)~=length(flags_toCheck)
        error('Directory length should match flags_toCheck');
    end
end

% Does user want to specify fid?
if isempty(fid) || (1 == flag_max_speed)
    fid = 0; % Default is to NOT print to console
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

%% fcn_INTERNAL_mergeForms
function mergedValue = fcn_INTERNAL_mergeForms(inputName, positionalValue, optionValue)
% One input given two ways (old positional, new Name=Value): use the one
% given; both given is an error
if ~isempty(positionalValue) && ~isempty(optionValue)
    error('DebugTools:queryNumberRange:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, fcn_INTERNAL_describe(positionalValue), inputName, fcn_INTERNAL_describe(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms

%% fcn_INTERNAL_describe
function valueText = fcn_INTERNAL_describe(value)
% A short text for a value in an error message: the value itself for
% numbers and text, the size and class for anything else (a listing)
if isnumeric(value) || islogical(value) || ischar(value) || isstring(value)
    valueText = mat2str(value);
else
    valueText = sprintf('a %s %s', mat2str(size(value)), class(value));
end
end % Ends fcn_INTERNAL_describe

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