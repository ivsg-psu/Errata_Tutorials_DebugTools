% script_test_fcn_DebugTools_parseStringIntoCells.m
% Tests fcn_DebugTools_parseStringIntoCells


% REVISION HISTORY:
% 2022_11_15 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally,
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_parseStringIntoCells
%   % * TESTs 20001-20002 (W026, L016): FigNum in every form gives the
%   %   % same cells and string; wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Test cases
%% Single character in cell array
result = fcn_DebugTools_parseStringIntoCells({'D'});
assert(isequal(result,{'D'}));

%% Empty character in cell array
result = fcn_DebugTools_parseStringIntoCells({''});
assert(isempty(result));

%% Complex input
inputString = 'This,isatest,of';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'},{'of'}]));

%% Complex input with white space and commas that should be ignored
inputString = 'This,   ,  ,  isatest,';
result = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'}]));

%% Check the merging of strings
inputString = 'This,   ,  ,  isatest,';
[result,result2] = fcn_DebugTools_parseStringIntoCells(inputString);
assert(isequal(result,[{'This'},{'isatest'}]));
assert(isequal(result2,'thisisatest'));

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
inputString = 'This,   ,  ,  isatest,';
callsToTry = {
    @() fcn_DebugTools_parseStringIntoCells(inputString, [])            % old positional form, empty
    @() fcn_DebugTools_parseStringIntoCells(inputString, FigNum=[])     % Name=Value, empty
    @() fcn_DebugTools_parseStringIntoCells(inputString, 'FigNum', [])  % 'Name',value pair
    @() fcn_DebugTools_parseStringIntoCells(inputString, "FigNum", [])  % "Name",value pair
    @() fcn_DebugTools_parseStringIntoCells(inputString, fignum=[])     % any case
    @() fcn_DebugTools_parseStringIntoCells(inputString, Fig=[])        % a short prefix of the name
    @() fcn_DebugTools_parseStringIntoCells(inputString, -1)            % fast mode, old positional form
    @() fcn_DebugTools_parseStringIntoCells(inputString, FigNum=-1)     % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    [result,result2] = callsToTry{ith_call}();
    assert(isequal(result,[{'This'},{'isatest'}]));
    assert(isequal(result2,'thisisatest'));
end

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, 5, FigNum=5)), ...
    'DebugTools:parseStringIntoCells:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_parseStringIntoCells(inputString, [], 4))));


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

%% fcn_INTERNAL_errorID
function errorID = fcn_INTERNAL_errorID(callToTry)
% Runs callToTry and returns the identifier of the error it stops with,
% or '' when it runs without an error
errorID = '';
try
    callToTry();
catch thisError
    errorID = thisError.identifier;
    if isempty(errorID)
        errorID = 'noIdentifier';
    end
    fprintf(1,'  stopped with: %s\n', thisError.message);
end
end % Ends fcn_INTERNAL_errorID
