function flagsStringWasFoundInFiles = fcn_DebugTools_directoryStringQuery(varargin) %#ok<STOUT,VANUS>
% fcn_DebugTools_directoryStringQuery
% MOVED TO REPOCENSUS. Every call stops with an error that says what to use
% instead. The function told which of the given files hold a given text.
%
% USE INSTEAD:
%
%      With access to RepoCensus (a private IVSG repo), the same inputs and
%      output:
%      flagsStringWasFoundInFiles = fcn_RepoCensus_directoryStringQuery(fileList, queryString, (figNum))
%
%      Without it, MATLAB's own functions, one true or false per file:
%      flagsFound = arrayfun(@(f) contains(fileread(fullfile(f.folder,f.name)), queryString), fileList);
%
% FORMAT:
%
%      (none: every call stops with the error
%      DebugTools:directoryStringQuery:movedToRepoCensus)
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
%     See the script: script_test_fcn_DebugTools_directoryStringQuery
%     for the replacement at work.
%
% This function was written on 2025_11_04 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, using fcn_DebugTools_replaceStringInDirectory as starter
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_directoryStringQuery (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_directoryStringQuery (W055, D099)
%   % * Moved to RepoCensus: only this pointer is left, and it stops with
%   %   % an error. Tools that search folders do not belong in a public repo

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

%% Main code starts here
% There are no input checks, no debug flags (MATLABFLAG_DEBUGTOOLS_...) and
% no plots here, since there is nothing left to check, debug or plot.

messageText = sprintf([ ...
    'fcn_DebugTools_directoryStringQuery has moved to the RepoCensus library and no longer works in DebugTools.\n' ...
    'Use one of these instead:\n' ...
    '  1. With access to RepoCensus (a private IVSG repo), the same inputs and output:\n' ...
    '     fcn_RepoCensus_directoryStringQuery(...)\n' ...
    '  2. Without it, MATLAB''s own functions, one true or false per file in fileList:\n' ...
    '     flagsFound = arrayfun(@(f) contains(fileread(fullfile(f.folder,f.name)), queryString), fileList);\n' ...
    'If the call is in script_test_all_functions.m, that script is out of date: run fcn_DebugTools_testRepoForRelease instead.']);
error('DebugTools:directoryStringQuery:movedToRepoCensus', '%s', messageText);

end % Ends main function
