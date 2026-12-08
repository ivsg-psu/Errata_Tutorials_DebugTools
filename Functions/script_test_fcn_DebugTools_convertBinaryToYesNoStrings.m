% script_test_fcn_DebugTools_convertBinaryToYesNoStrings.m
% tests fcn_DebugTools_convertBinaryToYesNoStrings.m

% REVISION HISTORY:
%
% 2024_10_24 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_convertBinaryToYesNoStrings
%   % * TESTs 20001-20002 (W026, L016): FID in every form gives the same
%   %   % strings; wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Need to put into standard form


%% Set up the workspace
close all

%% Test 1: Simple example

flags_binary = [0; 1; 0];
cellArrrayYesNo = fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary);

assert(isequal(cellArrrayYesNo,{'no';'yes';'no'}))

%% TEST case: every form of FID gives the same result (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FID gives the same result\n');
callsToTry = {
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, [])          % old positional form, empty
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, 1)           % old positional form
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, FID=1)       % Name=Value
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, 'FID', 1)    % 'Name',value pair
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, "FID", 1)    % "Name",value pair
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, fid=1)       % any case
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, F=1)         % a short prefix of the name
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, -1)          % fast mode, old positional form
    @() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, FID=-1)      % fast mode, Name=Value
    };
for ith_call = 1:numel(callsToTry)
    assert(isequal(callsToTry{ith_call}(), {'no';'yes';'no'}));
end

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, 1, FID=1)), ...
    'DebugTools:convertBinaryToYesNoStrings:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_convertBinaryToYesNoStrings(flags_binary, [], 4))));

%% Fail conditions
if 1==0
    %% ERROR for bad data folder
    bagName = "badData";
    rawdata = fcn_DataClean_loadMappingVanDataFromFile(bagName, bagName);
end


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
