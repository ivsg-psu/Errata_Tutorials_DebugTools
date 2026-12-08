% script_test_fcn_DebugTools_printTimeStringFromSeconds.m
% Tests fcn_DebugTools_printTimeStringFromSeconds


% REVISION HISTORY:
% 2026_04_11 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_printTimeStringFromSeconds
%   % * wrote the code originally, using fcn_DebugTools_parseStringIntoCells as
%   %   % a starter
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_printTimeStringFromSeconds
%   % * TESTs 20001-20002 (W026, L016): FigNum in every form gives the
%   %   % same result; wrong calls. (The full DEMO/TEST/FAST layout is
%   %   % W027 c.)

% TO-DO:
% 2026_04_11 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Test cases
%% Seconds
result = fcn_DebugTools_printTimeStringFromSeconds(45, -1);
assert(strcmp(result,'45.0 seconds'));

%% Minutes
result = fcn_DebugTools_printTimeStringFromSeconds(90, -1);
assert(strcmp(result,'1.5 minutes'));

%% Hours
result = fcn_DebugTools_printTimeStringFromSeconds(4000, -1);
assert(strcmp(result,'1.1 hours'));

%% Days
result = fcn_DebugTools_printTimeStringFromSeconds(500000, -1);
assert(strcmp(result,'5.8 days'));

%% TEST case: every form of FigNum gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FigNum gives the same result\n');
callsToTry = {
    @() fcn_DebugTools_printTimeStringFromSeconds(90)              % no option
    @() fcn_DebugTools_printTimeStringFromSeconds(90, [])          % old positional form, empty
    @() fcn_DebugTools_printTimeStringFromSeconds(90, 5)           % old positional form
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=5)    % Name=Value
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=[])   % Name=Value, empty
    @() fcn_DebugTools_printTimeStringFromSeconds(90, 'FigNum', 5) % 'Name',value pair
    @() fcn_DebugTools_printTimeStringFromSeconds(90, "FigNum", 5) % "Name",value pair
    @() fcn_DebugTools_printTimeStringFromSeconds(90, fignum=5)    % any case
    @() fcn_DebugTools_printTimeStringFromSeconds(90, Fig=5)       % a short prefix of the name
    @() fcn_DebugTools_printTimeStringFromSeconds(90, -1)          % fast mode, old positional form
    @() fcn_DebugTools_printTimeStringFromSeconds(90, FigNum=-1)   % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    assert(strcmp(callsToTry{ith_call}(), '1.5 minutes'));
end
close all;

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% FigNum given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, 5, FigNum=5)), ...
    'DebugTools:printTimeStringFromSeconds:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, 'FigNum'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_printTimeStringFromSeconds(90, [], 3))));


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
