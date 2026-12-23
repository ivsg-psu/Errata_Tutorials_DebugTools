function flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, flag_matchingType, typeExtension, fid, options)
%fcn_DebugTools_compareDirectoryListings
% compares a source and destination directory to check if files are located
% in destination directory that match the source directory.
%
% FORMAT:
%
%      flags_wasMatched = fcn_DebugTools_compareDirectoryListings(directoryListing_source, sourceRootString, destinationRootString, ...
%           (FlagMatchingType=flag_matchingType), (TypeExtension=typeExtension), (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_compareDirectoryListings(directoryListing_source,
%      sourceRootString, destinationRootString, (flag_matchingType),
%      (typeExtension), (fid)), still works, for existing callers.
%
% INPUTS:
%
%      directoryListing_source: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = dir(fullfile(cd,'**','*.*'));
%
%      sourceRootString: a string that lists the root of the
%      directoryListing_source, e.g. the bottom directory of the source
%      above which the content organization should be mirrored in the
%      destination directory
%
%      destinationRootString: a string that lists the root of the
%      directoryListing_source, e.g. the bottom directory of the source
%      above which the content organization should be mirrored in the
%      destination directory
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FlagMatchingType: a flag that sets the type of matching (default 1). Values
%      include:
%          
%           1: matches same type to same type (e.g., if the listings are
%           files in the source, matches to files in the destination. If
%           the listings are folders in the source, looks for folders in
%           the destination.
%
%           2: fileToFolder - matches files in the source to folders in the
%           destination
%
%           3: folderToFile - matches folders in the source to files in the
%           destination
% 
%      TypeExtension: the file type extension to add or omit, if
%      fileToFolder or folderToFile is set. Default is to use '.m'
%
%      FID: the fileID where to print. Default is 0, to NOT print results to
%      the console. If set to -1, skips any input checking or debugging, no
%      prints will be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      flags_wasMatched: a flag vector of Nx1 where N is the number of
%      listings in the source directory. The flag is set to 1 if the
%      listing in the source was found in the destination, and set to 0 if
%      not found.
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_compareDirectoryListings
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
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_compareDirectoryListings
%   % * Both-form inputs (W026, KIT-D031): FlagMatchingType, TypeExtension
%   %   % and FID may be given as Name=Value options; the old positional
%   %   % inputs still work. Giving one both ways is an error
%   %   % (DebugTools:compareDirectoryListings:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * With 5 inputs, fid used to be read from the 5th (typeExtension);
%   %   % each input now has its own slot
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_compareDirectoryListings (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_compareDirectoryListings (W055)
%   % * Header: the example listing uses MATLAB's dir. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FID=-1.
arguments
    directoryListing_source                        % the output of a dir command
    sourceRootString                               % the root of the source listing
    destinationRootString                          % the root to look in
    flag_matchingType {mustBeNumeric} = []         % OLD positional form, kept so existing calls still work
    typeExtension = []                             % OLD positional form
    fid {mustBeNumeric} = []                       % OLD positional form
    options.FlagMatchingType {mustBeNumeric} = []  % NEW Name=Value form
    options.TypeExtension = []                     % NEW Name=Value form
    options.FID {mustBeNumeric} = []               % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value) in a
    % numeric slot must stop with an error, not pass. (The extension slot
    % takes text, so a lone name there is read as the extension.)
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
flag_matchingType = fcn_INTERNAL_mergeForms('FlagMatchingType', flag_matchingType, options.FlagMatchingType);
typeExtension     = fcn_INTERNAL_mergeForms('TypeExtension',    typeExtension,     options.TypeExtension);
fid               = fcn_INTERNAL_mergeForms('FID',              fid,               options.FID);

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

    end
end

% Does user want to specify flag_matchingType?
if isempty(flag_matchingType)
    flag_matchingType = 1; % Default is 1
end

% Does user want to specify typeExtension?
if isempty(typeExtension)
    typeExtension = '.m'; % Default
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


NsourceFiles = length(directoryListing_source);
flags_wasMatched = zeros(NsourceFiles,1);

for ith_index = 1:NsourceFiles
    thisIndexName        = directoryListing_source(ith_index).name;
    thisFolderFillName   = directoryListing_source(ith_index).folder;
    thisFolder           = extractAfter(thisFolderFillName,sourceRootString);

    destinationFolder  = cat(2,destinationRootString,thisFolder);    
    destinationFullPath = fullfile(destinationFolder,thisIndexName);

    switch flag_matchingType
        case 1
            % Matching same to same
            if 1==directoryListing_source(ith_index).isdir
                if 7==exist(destinationFullPath,'dir')
                    flags_wasMatched(ith_index,1) = 1;
                end
            else
                if 2==exist(destinationFullPath,'file')
                    flags_wasMatched(ith_index,1) = 1;
                end
            end
        case 2
            % fileToFolder
            fixed_destinationFullPath = extractBefore(destinationFullPath,typeExtension);
            if 7==exist(fixed_destinationFullPath,'dir')
                flags_wasMatched(ith_index,1) = 1;
            end

        case 3
            % folderToFile
            fixed_destinationFullPath = cat(2,destinationFullPath,typeExtension);
            if 2==exist(fixed_destinationFullPath,'file')
                flags_wasMatched(ith_index,1) = 1;
            end
            
        otherwise
            error('Unknown matching type encountered: %.0d',flag_matchingType);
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
    error('DebugTools:compareDirectoryListings:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms

