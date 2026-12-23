function sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist, fid, options)
% fcn_DebugTools_sortDirectoryListingByTime
% Given a directory listing of files that have names ending in date
% formats, for example: filename_yyyy-MM-dd-HH-mm-ss,sorts the files
% by date. Useful to sort bag files whose names contain dates, for example:
%       mapping_van_2024-08-05-14-45-26_0
%
% FORMAT:
%
%      sorted_directory_filelist = fcn_DebugTools_sortDirectoryListingByTime(directory_filelist, (FID=fid))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_sortDirectoryListingByTime(directory_filelist, (fid)),
%      still works, for existing callers.
%
% INPUTS:
%
%      directory_filelist: a structure array that is the output of a
%      "dir" command. A typical output can be generated using:
%      directory_filelist = dir(fullfile(cd,'**','*.*'));
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FID: the fileID where to print (1 prints to the console). Default
%      is [], which prints nothing. If set to -1, skips any input checking
%      or debugging, no prints will be generated, and sets up code to
%      maximize speed.
%
% OUTPUTS:
%
%      sorted_directory_filelist: a structure array similar to the output
%      of a "dir" command, but where the listings are sorted by date
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_sortDirectoryListingByTime
%     for a full test suite.
%
% This function was written on 2024_10_13 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2024_09_13 - Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, copying out of DataClean library
% 
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_sortDirectoryListingByTime
%   % * Both-form inputs (W026, KIT-D031): FID may be given as a Name=Value
%   %   % option; the old positional fid still works. Giving both is an
%   %   % error (DebugTools:sortDirectoryListingByTime:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * Header: FID's default is [] (no print), as the code has always
%   %   % done; the header had said 1
%   % * B016: with a FID above 0 it stopped with "Unrecognized function or
%   %   % variable 'full_path_directory_to_create'" (a line copied from
%   %   % another function); it now prints how many files were sorted
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_sortDirectoryListingByTime (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_sortDirectoryListingByTime (W055)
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
    directory_filelist                % the output of a dir command
    fid {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FID {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FID' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FID (KIT-D031): use whichever was given; giving
% both is an error, since it is not clear which one was meant
if ~isempty(fid) && ~isempty(options.FID)
    error('DebugTools:sortDirectoryListingByTime:bothForms', ...
        'FID was given twice, as the old positional input (%s) and as FID=%s. Give it once, as FID=...', ...
        mat2str(fid), mat2str(options.FID));
end
if isempty(fid)
    fid = options.FID;
end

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

        % if nargin>=2
        %     % Check the variableTypeString input, make sure it is characters
        %     if ~ischar(variableTypeString)
        %         error('The variableTypeString input must be a character type, for example: ''Path'' ');
        %     end
        % end

    end
end

% Does user want to specify fid?
if isempty(fid) || (1 == flag_max_speed)
    fid = 0; % Default is NOT to print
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

Nfiles = length(directory_filelist);
timeNumbers = datetime(zeros(Nfiles,1), 0, 0);
for ith_file = 1:Nfiles
    fileName = directory_filelist(ith_file).name;
    timeNumbers(ith_file,1) = fcn_INTERNAL_findTimeFromName(fileName);
end

% Sort them
[~,sortedIndex] = sort(timeNumbers);

sorted_directory_filelist = directory_filelist(sortedIndex);

if fid>0
    % (Before B016, this line printed a variable from another function,
    % full_path_directory_to_create, and stopped with an error)
    fprintf(fid,'Sorted %.0f files by the date in their names\n', Nfiles);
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

%% fcn_INTERNAL_findTimeFromName
function timeNumber = fcn_INTERNAL_findTimeFromName(fileName)

timeString = [];
if length(fileName)>4
    splitName = strsplit(fileName,{'_','.'});
    for ith_split = 1:length(splitName)
        if contains(splitName{ith_split},'-')
            timeString = splitName{ith_split};
        end
    end
end
timeNumber = datetime(timeString,'InputFormat','yyyy-MM-dd-HH-mm-ss');
end % Ends fcn_INTERNAL_findTimeFromName