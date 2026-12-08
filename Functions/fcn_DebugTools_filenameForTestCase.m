function [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString, NdigitsInCount, fileExtensionString, fid, options)
%% fcn_DebugTools_filenameForTestCase
% Given a file name prefix and a target folder, finds the next unused file
% name such that no existing files are overwritten. This is useful to
% capture and save data to a file for debugging when errors are generated.
% See the test script for an example implementation.
%
% FORMAT:
%
%      [fileName, flagSuccessful] = fcn_DebugTools_filenameForTestCase(...
%         directoryToCheck, filePrefixString, ...
%         (NdigitsInCount=NdigitsInCount), ...
%         (FileExtensionString=fileExtensionString), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_filenameForTestCase(directoryToCheck, filePrefixString,
%      (NdigitsInCount), (fileExtensionString), (fid)), still works, for
%      existing callers.
%
% INPUTS:
%
%      directoryToCheck: a string containing the name of the directory to
%      check. For example: directoryToCheck = fullfile(cd,'Data')
%
%      filePrefixString: a string containing the first part of the filename,
%      for example: 'ExampleData_fitROSTime2GPSTime_Case9'
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      NdigitsInCount: the number of digits in the case countup index that
%      occur after the prefix string. The default is 4. Thus, the example
%      prefix, 'ExampleData_fitROSTime2GPSTime_Case9' with 4 digits would
%      range in filenames from: 
%           ExampleData_fitROSTime2GPSTime_Case90001 
%      to
%           ExampleData_fitROSTime2GPSTime_Case99999
%
%      FileExtensionString: a string listing the file extension, for example
%      '.mat' (this is the default).
%
%      FID: a FID number to print results (1 prints to the console). If
%      set to -1, skips any input checking or debugging, no prints will be
%      generated, and sets up code to maximize speed. Default is [], which
%      prints nothing.
%
% OUTPUTS:
%
%      fileName: the FULL PATH (directoryToCheck plus the file name) of the
%      first numbered name not yet used, counting up from 1: prefix, the
%      number with NdigitsInCount digits, extension. If a number in the
%      middle is free (files 0001 and 0003 exist), that gap is used
%      (0002). Empty if every number is used.
%
%      flagSuccessful: true if a free name was found, false if every
%      number with that many digits is already used
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
% See the script: script_test_fcn_DebugTools_filenameForTestCase
% for a full test suite.
%
% This function was written on 2025_12_18 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2025_12_18 - S. Brennan
% - first write of the function using
%   % fcn_DebugTools_debug+PrintStringToNCharacters as a starter
%
% 2026_12_07 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header only (W019): OUTPUTS now say fileName is the full path, and
%   % that the first free number from 1 is used (a gap is filled), not
%   % one higher than the highest found
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_filenameForTestCase
%   % * Both-form inputs (W026, KIT-D031): NdigitsInCount,
%   %   % FileExtensionString and FID may be given as Name=Value options;
%   %   % the old positional inputs still work. Giving one input both ways
%   %   % is an error (DebugTools:filenameForTestCase:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * Header: FID's default is [] (no print), as the code has always
%   %   % done; the header had said 1
%   % * B015: a string (double-quoted) extension or prefix stopped with an
%   %   % error in exist(); both are now turned into char first
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_filenameForTestCase (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_12_18 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    directoryToCheck                               % the folder to look in
    filePrefixString                               % the start of each file name
    NdigitsInCount {mustBeNumeric} = []            % OLD positional form, kept so existing calls still work
    fileExtensionString = []                       % OLD positional form
    fid {mustBeNumeric} = []                       % OLD positional form
    options.NdigitsInCount {mustBeNumeric} = []    % NEW Name=Value form
    options.FileExtensionString = []               % NEW Name=Value form
    options.FID {mustBeNumeric} = []               % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value) in a
    % numeric slot must stop with an error, not pass. (The extension slot
    % takes text, so a lone name there is read as the extension.)
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
NdigitsInCount      = fcn_INTERNAL_mergeForms('NdigitsInCount',      NdigitsInCount,      options.NdigitsInCount);
fileExtensionString = fcn_INTERNAL_mergeForms('FileExtensionString', fileExtensionString, options.FileExtensionString);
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

        % Check the directoryToCheck input
        fcn_DebugTools_checkInputsToFunctions(directoryToCheck, 'DoesDirectoryExist');

        % Check the filePrefixString input
        fcn_DebugTools_checkInputsToFunctions(filePrefixString, '_of_char_strings');

    end
end

% Does user want to specify NdigitsInCount?
if isempty(NdigitsInCount)
    NdigitsInCount = 4; % Default is 4
else
    % Check the NdigitsInCount input
    fcn_DebugTools_checkInputsToFunctions(NdigitsInCount, 'strictlypositive_1column_of_integers',[1 1]);
end

% Does user want to specify the file extension?
if isempty(fileExtensionString)
    fileExtensionString = '.mat'; % Default
end

% Use char for the text inputs: a string ("...") would make the name built
% below a string array, which exist() cannot check (B015)
fileExtensionString = char(fileExtensionString);
filePrefixString    = char(filePrefixString);

% Check to see if user specifies fid?
flag_do_plots = 0; % Default is to NOT print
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

fileIndex = 1;
flagFileFound = 1;
while 1==flagFileFound
    % Produce a formatting string. It will have a format like: %04d if for
    % 4 digits, or %07d for 7 digits
    formattingString = cat(2,'%0',sprintf('%.0d',NdigitsInCount),'d');

    % Produce a string that stores the number case. For example, for 4
    % digits, this produces a number such as 0001 up to 9999
    caseString = sprintf(formattingString,fileIndex);
    fileOnlyName = cat(2,filePrefixString,caseString,fileExtensionString);
    testName = fullfile(directoryToCheck,fileOnlyName);
    if exist(testName,'file')
        fileIndex = fileIndex+1;
    else
        fileName = testName;
        flagFileFound = 0;
        flagSuccessful = true;
    end

    % Is the count too high?
    if fileIndex>=(10^NdigitsInCount)
        flagFileFound = 0;
        flagSuccessful = false;
        fileName = [];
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
if 1 == flag_do_plots
    if flagSuccessful
        fprintf(fid,'Success in finding new name. The next available file name found to be: %s\n', fileName);
    else
        fprintf(fid,'Unable to find a new name. Last tested file (failure) was: %s\n',testName );
    end
end % Ends the flag_do_plot if statement

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends the function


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
    error('DebugTools:filenameForTestCase:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms

