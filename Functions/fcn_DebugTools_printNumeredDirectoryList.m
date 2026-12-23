function fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, directoryRoot, fid, options)
%fcn_DebugTools_printNumeredDirectoryList
% prints a directory file list alongside lists of flags and details.
%
% FORMAT:
%
%      fcn_DebugTools_printNumeredDirectoryList(directory_filelist, cellArrayHeaders, cellArrayValues, (DirectoryRoot=directoryRoot), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs, in any order. Any
%      option not given takes its default. The older positional form,
%      fcn_DebugTools_printNumeredDirectoryList(directory_filelist,
%      cellArrayHeaders, cellArrayValues, (directoryRoot), (fid)), still
%      works, for existing callers.
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = dir(fullfile(cd,'**','*.*'));
%
%      cellArrayHeaders: a [Nx1] cell array of strings representing the
%      headers. Note: the printing width of each column is inhereted by the
%      length of each string.
%
%      cellArrayValues: a cell array of the contents to be printed
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      DirectoryRoot: a string representing the root of the directory
%      listing. By default, this is empty. However, in some folder
%      printings, the listing is intended for relative and not absolute
%      folder locations. By entering a string for the "root" of the
%      directory listing, the folders are printed in "relative to root"
%      format which makes printing more simple.
%
%      FID: -1 is fast mode: nothing is printed and no input is checked.
%      With any other value, and with none, the list is printed to the
%      console (it is not printed to a file; B017).
%
% OUTPUTS:
%
%      (printing to console)
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_printNumeredDirectoryList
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
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_printNumeredDirectoryList
%   % * Updated cprintf formatting to be compatible with new version
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printNumeredDirectoryList
%   % * Both-form inputs (W026, KIT-D031): DirectoryRoot and FID may be
%   %   % given as Name=Value options; the old positional inputs still
%   %   % work. Giving one input both ways is an error
%   %   % (DebugTools:printNumeredDirectoryList:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * An option name with no value (a lone 'FID') stops with an error
%   %   % (DebugTools:printNumeredDirectoryList:nameWithoutValue) instead
%   %   % of being used as the folder root
%   % * A folder root found in none of the listed folders gives a warning
%   %   % (DebugTools:printNumeredDirectoryList:rootNotInListing): it is
%   %   % how a misspelled option name such as Color=5 shows up
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printNumeredDirectoryList (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printNumeredDirectoryList (W074)
%   % * Fixed bug (B017): FID=-1, fast mode, printed the list; it now
%   %   % prints nothing. Every other call prints as before. Header
%   %   % corrected: FID does not send the list to a file
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_printNumeredDirectoryList (W055)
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
    directory_filelist                  % the output of MATLAB's dir
    cellArrayHeaders                    % the column headers
    cellArrayValues                     % the contents to print
    directoryRoot = []                  % OLD positional form, kept so existing calls still work
    fid {mustBeNumeric} = []            % OLD positional form
    options.DirectoryRoot = []          % NEW Name=Value form
    options.FID {mustBeNumeric} = []    % NEW Name=Value form
    % directoryRoot has no validator: it is text. Text that matches an
    % option name and is followed by a value is read as that name; a
    % folder path never matches. A name with no value is caught below.
    % mustBeNumeric: text such as a lone 'FID' (a name with no value)
    % in the fid slot must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
directoryRoot = fcn_INTERNAL_mergeForms('DirectoryRoot', directoryRoot, options.DirectoryRoot);
fid           = fcn_INTERNAL_mergeForms('FID',           fid,           options.FID);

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
        % in the text slot directoryRoot, since MATLAB reads text there as
        % an option name only when a value follows it. A folder root is
        % never an option name, so stop with an error.
        optionNames = {'DirectoryRoot', 'FID'};
        if (ischar(directoryRoot) || isstring(directoryRoot)) && isscalar(string(directoryRoot)) ...
                && strlength(string(directoryRoot)) > 0 ...
                && any(startsWith(optionNames, string(directoryRoot), 'IgnoreCase', true))
            error('DebugTools:printNumeredDirectoryList:nameWithoutValue', ...
                'The option name ''%s'' was given with no value after it. Give it as Name=Value, e.g. FID=1.', ...
                char(directoryRoot));
        end

        % A misspelled option name with a value (such as Color=5) also
        % lands in directoryRoot, as the text 'Color'. A real root is part
        % of the listed folders, so warn when it is in none of them. (A
        % warning, not an error, so that no existing caller breaks.)
        if ~isempty(directoryRoot) && ~isempty(directory_filelist) ...
                && ~any(contains(string({directory_filelist.folder}), string(directoryRoot)))
            warning('DebugTools:printNumeredDirectoryList:rootNotInListing', ...
                'The folder root ''%s'' is not part of any folder in the listing. Was an option name misspelled?', ...
                char(string(directoryRoot)));
        end
    end
end

% Fast mode prints nothing, and printing is all this function does (B017)
if 1 == flag_max_speed
    return
end

% Does user want to specify directoryRoot?
if isempty(directoryRoot)
    directoryRoot = ''; % Default is empty
end

% Does user want to specify fid?
if isempty(fid)
    fid = 0; % The default. The list is printed to the console all the same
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


% Check that the data is consistent
% First, ensure the number of column headers is equal to the number of data
% arrays
NcolumnsToPrint = length(cellArrayHeaders);
if NcolumnsToPrint~=length(cellArrayValues(1,:))
    error('Mismatch in number of headers versus number of data');
end

% Next, ensure the length of data in each data array is equal to the number
% of files we are summarizing
NfilesToSummarize = length(directory_filelist);
if NfilesToSummarize~=length(cellArrayValues(:,1))
    error('Mismatch between number of files and number of data rows');
end

% Prepare to print
% Find the number of characters in each column, using the headers
Ncharacters_eachColumn = ones(NcolumnsToPrint,1);
for ith_header = 1:NcolumnsToPrint
    headerString = cellArrayHeaders{ith_header};
    Ncharacters_eachColumn(ith_header,1) = length(headerString);
end

% Print the headers
fprintf(1,'\n\n\t\t');
for ith_header = 1:NcolumnsToPrint
    headerString = cellArrayHeaders{ith_header};
    formattedHeaderString  = fcn_DebugTools_debugPrintStringToNCharacters(headerString,Ncharacters_eachColumn(ith_header,1));
    fprintf(1,'%s\t',formattedHeaderString);
end
fprintf(1,'\n');

% Print the data
previous_folder = '';
for ith_bagFile = 1:NfilesToSummarize
    thisFolderFillName   = directory_filelist(ith_bagFile).folder;

    % How is the folder to be printed?
    if ~isempty(directoryRoot)
        thisFolder           = extractAfter(thisFolderFillName,directoryRoot);
    else
        thisFolder = thisFolderFillName;
    end

    if ~strcmp(thisFolder,previous_folder)
        fprintf(1,'Folder: %s:\n',thisFolder);
        previous_folder = thisFolder;
    end


    fprintf(1,'\t%.0d\t', ith_bagFile);
    for ith_header = 1:NcolumnsToPrint
        thisColumnData = cellArrayValues{ith_bagFile, ith_header};
        if ischar(thisColumnData) && strcmp(thisColumnData,'yes')
            printString = fcn_DebugTools_debugPrintStringToNCharacters('yes',Ncharacters_eachColumn(ith_header,1));
            fprintf(1,'%s\t',printString);
        elseif ischar(thisColumnData) && strcmp(thisColumnData,'no')
            printString = fcn_DebugTools_debugPrintStringToNCharacters('no',Ncharacters_eachColumn(ith_header,1));
            fcn_DebugTools_cprintf('*Black',sprintf('%s\t',printString));
        elseif ischar(thisColumnData)
            printString = fcn_DebugTools_debugPrintStringToNCharacters(thisColumnData,Ncharacters_eachColumn(ith_header,1));
            fprintf(1,'%s\t',printString);
        elseif isscalar(thisColumnData)
            temp = char(formattedDisplayText(thisColumnData,"LineSpacing","compact","SuppressMarkup",true));
            numberIndicies = regexp(temp,'\d');
            thisColumnString = temp(min(numberIndicies):max(numberIndicies));
            printString = fcn_DebugTools_debugPrintStringToNCharacters(thisColumnString,Ncharacters_eachColumn(ith_header,1));
            fprintf(1,'%s\t',printString);
        else
            error('Unable to print this data type!');

        end
    end
    fprintf(1,'\n');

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
    error('DebugTools:printNumeredDirectoryList:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms
