function fcn_DebugTools_replaceStringInDirectory(varargin) %#ok<VANUS>
% fcn_DebugTools_replaceStringInDirectory
% MOVED TO REPOCENSUS. Every call stops with an error that says what to use
% instead, and changes no file. The function replaced a text in the files
% of a folder.
%
% USE INSTEAD:
%
%      With access to RepoCensus (a private IVSG repo), the same inputs. It
%      only lists what it would change until DoReplace=true is added:
%      fcn_RepoCensus_replaceStringInDirectory(directoryPath, oldString, newString, (filenameNewString), (flagSkipCommentedLines), (figNum), DoReplace=true)
%
%      Without it, MATLAB's own functions, one file at a time:
%      writelines(replace(readlines(fileName), oldString, newString), fileName);
%
% FORMAT:
%
%      (none: every call stops with the error
%      DebugTools:replaceStringInDirectory:movedToRepoCensus)
%
% INPUTS:
%
%      (any: they are not read)
%
% OUTPUTS:
%
%      (none)
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_replaceStringInDirectory
%     for the replacement at work.
%
% This function was written on 2025_09_26 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2025_09_26 - sbrennan@psu.edu
% - wrote the code originally, using breakDataIntoLaps as starter
%
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated debug flags
% - Added figNum input
% - Fixed variable naming for clarity:
% - Changed _LAPS_ global vars to _DEBUGTOOLS_
%
% 2025_11_13 by Sean Brennan, sbrennan@psu.edu
% - added filenameNewString input
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
% - In fcn_DebugTools_replaceStringInDirectory
%   % * Added verification for changing input
%
% 2025_11_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_replaceStringInDirectory
%   % * Added flag option to specify skip or no-skip on lines for
%   %   % replacements
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The Y/N answer (asked when figNum is given) is read with
%   % fcn_DebugTools_getTypedInput (W025), so a test can answer it
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_replaceStringInDirectory (W055, D099)
%   % * Moved to RepoCensus: only this pointer is left, and it stops with
%   %   % an error. Tools that search or change folders do not belong in a
%   %   % public repo

% TO-DO:
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - (none open)

%% Main code starts here
% There are no input checks, no debug flags (MATLABFLAG_DEBUGTOOLS_...) and
% no plots here, since there is nothing left to check, debug or plot.

messageText = sprintf([ ...
    'fcn_DebugTools_replaceStringInDirectory has moved to the RepoCensus library and no longer works in DebugTools. No file was changed.\n' ...
    'Use one of these instead:\n' ...
    '  1. With access to RepoCensus (a private IVSG repo), the same inputs. It only lists\n' ...
    '     what it would change until you add DoReplace=true:\n' ...
    '     fcn_RepoCensus_replaceStringInDirectory(..., DoReplace=true)\n' ...
    '  2. Without it, MATLAB''s own functions, one file at a time:\n' ...
    '     writelines(replace(readlines(fileName), oldString, newString), fileName);']);
error('DebugTools:replaceStringInDirectory:movedToRepoCensus', '%s', messageText);

end % Ends main function
