% script_test_fcn_DebugTools_convertVariableToCellString.m
% Tests fcn_DebugTools_convertVariableToCellString
% Written in 2023_01_18 by S.Brennan


% REVISION HISTORY:
% 
% 2023_01_18 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally, 
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_convertVariableToCellString
%   % * Fixed bad calls to AutoExam
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_convertVariableToCellString
%   % * TESTs 20001-20003: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Need to put into standard form



% Test cases
%% Single character in cell array
result = fcn_DebugTools_convertVariableToCellString({'A'});
assert(isequal(result,{'A'}));

%% Single number in cell array - should convert to "pretty" view
result = fcn_DebugTools_convertVariableToCellString({4});
assert(isequal(result,{'4'}));

%% Two numbers in a cell array 
input = [{45},{9}];
result = fcn_DebugTools_convertVariableToCellString(input);
assert(isequal(result,{'45, 9'}));

%% Single character in cell array
result = fcn_DebugTools_convertVariableToCellString({'D'});
assert(isequal(result,{'D'}));

%% Empty single input
result = fcn_DebugTools_convertVariableToCellString({''});
assert(isempty(result{1}));

%% Numeric single input
result = fcn_DebugTools_convertVariableToCellString(2.34);
assert(isequal(result,{'2.34'}));

%% Multiple character in cell array
result = fcn_DebugTools_convertVariableToCellString([{'D'},{'abc'}]);
assert(isequal(result,{'D, abc'}));

%% Multiple mixed character, numeric in cell array
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2}]);
assert(isequal(result,{'D, 2'}));

%% Multiple mixed character, numeric in cell array ending in space
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc ']);
assert(isequal(result,{'D, 2, abc '}));

%% Multiple mixed character, numeric in cell array ending in string with commas
result = fcn_DebugTools_convertVariableToCellString([{'D'},{2},'abc , 123']);
assert(isequal(result,{'D, 2, abc , 123'}));

%% Character input
result = fcn_DebugTools_convertVariableToCellString('abc');
assert(isequal(result,{'abc'}));

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
inputVariable = [{'D'},{2},'abc'];
expected = {'D, 2, abc'};
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable), expected));                 % no FigNum
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, []), expected));             % old positional form, empty
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 5), expected));              % old positional form
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=5), expected));       % Name=Value
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=[]), expected));      % Name=Value, empty
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'FigNum', 5), expected));    % 'Name',value pair
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, "FigNum", 5), expected));    % "Name",value pair
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'fignum', 5), expected));    % any case
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, Fig=5), expected));          % a short start of the name

%% TEST case: fast mode in every form, FigNum=-1 (W026, L016)
fprintf(1,'Figure 20002: TEST case: fast mode in every form\n');
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, -1), expected));             % old positional form
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, FigNum=-1), expected));      % Name=Value
assert(isequal(fcn_DebugTools_convertVariableToCellString(inputVariable, 'FigNum', -1), expected));   % 'Name',value pair

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20003: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 5, FigNum=6)), ...
    'DebugTools:convertVariableToCellString:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertVariableToCellString(2, 5, 6))));

%% Functions follow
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
