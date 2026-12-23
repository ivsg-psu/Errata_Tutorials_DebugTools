function directory_filelist  = fcn_DebugTools_listDirectoryContents(varargin) %#ok<STOUT,VANUS>
% fcn_DebugTools_listDirectoryContents
% MOVED TO REPOCENSUS. Every call stops with an error that says what to use
% instead. The function listed the files and folders under given folders.
%
% USE INSTEAD:
%
%      With access to RepoCensus (a private IVSG repo), the same inputs and
%      output:
%      directory_filelist = fcn_RepoCensus_listDirectoryContents(rootdirs, (fileQueryString), (flag_fileOrDirectory), (fid))
%
%      Without it, MATLAB's own dir, which gives the same list:
%      directory_filelist = dir(fullfile(folder,'**','*.m'));   % in the folder and below
%
% FORMAT:
%
%      (none: every call stops with the error
%      DebugTools:listDirectoryContents:movedToRepoCensus)
%
% INPUTS:
%
%      (any: they are not read)
%
% OUTPUTS:
%
%      (none: the call stops before giving one)
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_listDirectoryContents
%     for the replacement at work.
%
% This function was written on 2024_10_13 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2024_10_13 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, copying out of DataClean library
%
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
% - Fixed variable naming for clarity:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_listDirectoryContents (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_listDirectoryContents (W043)
%   % * Header: fid's default is 0 (nothing printed), as the code has
%   %   % always done; the header said 1. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_listDirectoryContents (W055, D099)
%   % * Moved to RepoCensus: only this pointer is left, and it stops with
%   %   % an error. Tools that search folders do not belong in a public repo

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

%% Main code starts here
% There are no input checks, no debug flags (MATLABFLAG_DEBUGTOOLS_...) and
% no plots here, since there is nothing left to check, debug or plot.

messageText = sprintf([ ...
    'fcn_DebugTools_listDirectoryContents has moved to the RepoCensus library and no longer works in DebugTools.\n' ...
    'Use one of these instead:\n' ...
    '  1. With access to RepoCensus (a private IVSG repo), the same inputs and output:\n' ...
    '     fcn_RepoCensus_listDirectoryContents(...)\n' ...
    '  2. Without it, MATLAB''s own dir, for a folder and everything below it:\n' ...
    '     fileList = dir(fullfile(folder,''**'',''*.m''));']);
error('DebugTools:listDirectoryContents:movedToRepoCensus', '%s', messageText);

end % Ends main function
