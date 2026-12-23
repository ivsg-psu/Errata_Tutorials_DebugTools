function fcn_DebugTools_printDirectoryListing(directory_filelist, titleString, rootDirectoryString, fid, options)
% fcn_DebugTools_printDirectoryListing
% Prints a listing of a directory into either a console, a file, or a
% markdown file with markdown formatting.
%
% FORMAT:
%
%      fcn_DebugTools_printDirectoryListing(directory_filelist, (TitleString=titleString), (RootDirectoryString=rootDirectoryString), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs, in any order. Any
%      option not given takes its default. The older positional form,
%      fcn_DebugTools_printDirectoryListing(directory_filelist,
%      (titleString), (rootDirectoryString), (fid)), still works, for
%      existing callers.
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = dir(fullfile(cd,'**','*.*'));
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      TitleString: a title put at the top of the listing. The default is:
%      "CONTENTS FOUND:"
%
%      RootDirectoryString: a string to specify the root directory of the query,
%      thus forcing a MARKDOWN print style. The default is empty, to NOT
%      print in MARKDOWN
%
%      FID: the fileID where to print. Default is 1, to print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      (none)
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_printDirectoryListing
%     for a full test suite.
%
% This function was written on 2024_10_13 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2024_09_13 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, copying out of DataClean library
% 
% 2025_09_19 by Sean Brennan, sbrennan@psu.edu
% - minor bug fixes for when printing to markdown format
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printDirectoryListing
%   % * Both-form inputs (W026, KIT-D031): TitleString,
%   %   % RootDirectoryString and FID may be given as Name=Value options;
%   %   % the old positional inputs still work. Giving one input both ways
%   %   % is an error (DebugTools:printDirectoryListing:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * An option name with no value (a lone 'FID') stops with an error
%   %   % (DebugTools:printDirectoryListing:nameWithoutValue) instead of
%   %   % being used as the title or root. A root that is not text stops
%   %   % (...:badRoot); a root found in none of the listed folders warns
%   %   % (...:rootNotInListing). These catch misspelled option names.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printDirectoryListing (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_13 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printDirectoryListing (W060, D100)
%   % * DEPENDENCIES no longer lists two DataClean functions this function
%   %   % never calls (left from the copy). No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printDirectoryListing (W074)
%   % * Fixed bug (B017): FID=-1, fast mode, printed the listing to the
%   %   % console; it now prints nothing. Every other call prints as before
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printDirectoryListing (W055)
%   % * Header: the example listing uses MATLAB's dir. No change to the code

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    directory_filelist                      % the output of MATLAB's dir
    titleString = []                        % OLD positional form, kept so existing calls still work
    rootDirectoryString = []                % OLD positional form
    fid {mustBeNumeric} = []                % OLD positional form
    options.TitleString = []                % NEW Name=Value form
    options.RootDirectoryString = []        % NEW Name=Value form
    options.FID {mustBeNumeric} = []        % NEW Name=Value form
    % titleString and rootDirectoryString have no validator: they are
    % text. Text that matches an option name and is followed by a value
    % is read as that name; a lone name with no value is caught below.
    % mustBeNumeric: a lone 'FID' in the fid slot must stop with an error
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
titleString         = fcn_INTERNAL_mergeForms('TitleString',         titleString,         options.TitleString);
rootDirectoryString = fcn_INTERNAL_mergeForms('RootDirectoryString', rootDirectoryString, options.RootDirectoryString);
fid                 = fcn_INTERNAL_mergeForms('FID',                 fid,                 options.FID);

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

        % An option name given with no value (such as a lone 'FID') lands
        % in a text slot (the title or the root), since MATLAB reads text
        % there as an option name only when a value follows it. Stop with
        % an error.
        optionNames = {'TitleString', 'RootDirectoryString', 'FID'};
        textSlots = {titleString, rootDirectoryString};
        for ith_slot = 1:numel(textSlots)
            thisText = textSlots{ith_slot};
            if (ischar(thisText) || isstring(thisText)) && isscalar(string(thisText)) ...
                    && strlength(string(thisText)) > 0 ...
                    && any(startsWith(optionNames, string(thisText), 'IgnoreCase', true))
                error('DebugTools:printDirectoryListing:nameWithoutValue', ...
                    'The option name ''%s'' was given with no value after it. Give it as Name=Value, e.g. FID=1.', ...
                    char(thisText));
            end
        end

        % The root is text. (A misspelled option name with a value, such
        % as Color=5, lands as the title 'Color' and the root 5.)
        if ~isempty(rootDirectoryString) && ~(ischar(rootDirectoryString) || isstring(rootDirectoryString))
            error('DebugTools:printDirectoryListing:badRoot', ...
                'RootDirectoryString must be text, not %s. (Was an option name misspelled?)', ...
                class(rootDirectoryString));
        end

        % A real root is part of the listed folders: warn when it is in
        % none of them. (A warning, not an error, so that no existing
        % caller breaks.)
        if ~isempty(rootDirectoryString) && ~isempty(directory_filelist) ...
                && ~any(contains(string({directory_filelist.folder}), string(rootDirectoryString)))
            warning('DebugTools:printDirectoryListing:rootNotInListing', ...
                'The root ''%s'' is not part of any folder in the listing. Was an option name misspelled?', ...
                char(string(rootDirectoryString)));
        end
    end
end

% Fast mode prints nothing, and printing is all this function does (B017)
if 1 == flag_max_speed
    return
end

% Does user want to specify titleString?
if isempty(titleString)
    titleString = 'CONTENTS FOUND:';
end

% Does user want to specify rootDirectoryString?
flag_printMarkdownReady = 0;
if ~isempty(rootDirectoryString)
    flag_printMarkdownReady = 1;
end

% Does user want to specify fid?
if isempty(fid)
    fid = 1; % Default is to print to console
end

flag_do_plots = 0; % Nothing to plot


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


%%%%
% Print the title
fprintf(fid,'\n%s\n',titleString);

% Print the fields
previousDirectory = '';
for jth_file = 1:length(directory_filelist)
    thisFolder = directory_filelist(jth_file).folder;

    % If directory is NOT the same as the previous print, print the
    % directory name. This print will have different formats depending on
    % whether it is to a README or to the console.
    if ~strcmp(thisFolder,previousDirectory)
        % Update the previous directory variable for this new directory
        previousDirectory = thisFolder;

        % Are we printing to a README?
        if 1==flag_printMarkdownReady

            % Yes - printing to a README. Need to make a "clean" header
            % string, one that converts the subdirectories into a good
            % print string.
            subFolderName = extractAfter(thisFolder,rootDirectoryString);
            directoryParts = split(subFolderName,filesep);
            if iscell(directoryParts)
                cleanString = '';
                for ith_part = 1:length(directoryParts)
                    if ~isempty(directoryParts{ith_part})
                        cleanString = cat(2,cleanString,directoryParts{ith_part},' ');
                    end
                end
            else
                cleanString = directoryParts;
            end
            if isempty(cleanString)
                cleanString = '(root)';
            end
            fprintf(fid,'\n## %s\n\n',cleanString);
        else
            fprintf(fid,'Folder: %s\n',thisFolder);
        end
    end
    if 1==flag_printMarkdownReady
        fprintf(fid,'* %s\n',directory_filelist(jth_file).name);
    else
        fprintf(fid,'\t%s\n',directory_filelist(jth_file).name);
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
if (1==flag_do_plots)

    % Nothing to plot!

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
    error('DebugTools:printDirectoryListing:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms
