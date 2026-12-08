% script_test_fcn_DebugTools_extractNumberFromStringCell
% Tests fcn_DebugTools_extractNumberFromStringCell
% Written in 2022_11_15 by S.Brennan


% REVISION HISTORY:
% 
% 2022_11_15
% - first write of the code
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_extractNumberFromStringCell
%   % * TESTs 20001-20003: FigNum in every form (positional, Name=Value,
%   %   % 'Name',value, any case, short name), fast mode, and wrong calls
%   %   % (both forms, a name with no value, an unknown name, too many)
%   %   % (W026, L016)

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - need to put into standard format


% Test cases
%% Single character in cell array
result = fcn_DebugTools_extractNumberFromStringCell({'1 turtle'});
assert(isequal(result,{'1'}));

%% Decimal number in cell array
result = fcn_DebugTools_extractNumberFromStringCell({'0.4'});
assert(isequal(result,{'0.4'}));

%% Empty character in cell array
result = fcn_DebugTools_extractNumberFromStringCell({''});
assert(isempty(result));

%% No number characters in cell array
result = fcn_DebugTools_extractNumberFromStringCell({'   '});
assert(isempty(result));

%% Negative value in cell array
result = fcn_DebugTools_extractNumberFromStringCell({'-1 turtles'});
assert(isequal(result,{'-1'}));

%% Two numbers in a cell array 
input = {'1 if by land and 2 if by sea'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'1'}));

%% No number in cell array - should be empty
result = fcn_DebugTools_extractNumberFromStringCell({'turtles'});
assert(isempty(result));

%% Many numbers in a cell array, and the one we seek repeats. Should grab first one only.
input = {'4 score and 7 years ago, 4 and 20 blackbirds'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'4'}));

%% PSU ID number embeded in text
input = {'abc123@psu.edu'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'123'}));

%% Number with a leading zero, need to remove this
input = {'016'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'16'}));

%% Number with lots of leading zeros, need to remove this
input = {'0000016'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'16'}));

%% Number with lots of leading zeros, but only zero, need to simplify
input = {'00000'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'0'}));

%% Decimal number in cell array with leading zeros
result = fcn_DebugTools_extractNumberFromStringCell({'0000.4'});
assert(isequal(result,{'0.4'}));

%% Decimal number in cell array with no zeros
result = fcn_DebugTools_extractNumberFromStringCell({'.4'});
assert(isequal(result,{'0.4'}));

%% Negative decimal number in cell array, with leading zero
result = fcn_DebugTools_extractNumberFromStringCell({'-0.4'});
assert(isequal(result,{'-0.4'}));

%% Negative decimal number in cell array, no leadng zero
result = fcn_DebugTools_extractNumberFromStringCell({'-.4'});
assert(isequal(result,{'-0.4'}));

%% Decimal number, negative, in cell array with leading zeros
result = fcn_DebugTools_extractNumberFromStringCell({'-0000.4'});
assert(isequal(result,{'-0.4'}));

%% Decimal number, negative, in cell array with leading zeros and text
result = fcn_DebugTools_extractNumberFromStringCell({'My number is -0000.4'});
assert(isequal(result,{'-0.4'}));

%% Show that cannot catch a leading negative if separated from the number!
result = fcn_DebugTools_extractNumberFromStringCell({'My number is - 0000.4'});
assert(isequal(result,{'0.4'}));

%% Number with lots of leading zeros, need to remove this
input = {'001600'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'1600'}));

%% Negative number with lots of leading zeros, need to remove this
input = {'-0000016'};
result = fcn_DebugTools_extractNumberFromStringCell(input);
assert(isequal(result,{'-16'}));

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
inputStringCell = {'1 turtle'};
expected = {'1'};
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell), expected));                 % no FigNum
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, []), expected));             % old positional form, empty
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 5), expected));              % old positional form
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=5), expected));       % Name=Value
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=[]), expected));      % Name=Value, empty
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'FigNum', 5), expected));    % 'Name',value pair
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, "FigNum", 5), expected));    % "Name",value pair
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'fignum', 5), expected));    % any case
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, Fig=5), expected));          % a short start of the name

%% TEST case: fast mode in every form, FigNum=-1 (W026, L016)
fprintf(1,'Figure 20002: TEST case: fast mode in every form\n');
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, -1), expected));             % old positional form
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, FigNum=-1), expected));      % Name=Value
assert(isequal(fcn_DebugTools_extractNumberFromStringCell(inputStringCell, 'FigNum', -1), expected));   % 'Name',value pair

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20003: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 5, FigNum=6)), ...
    'DebugTools:extractNumberFromStringCell:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_extractNumberFromStringCell({'1'}, 5, 6))));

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

