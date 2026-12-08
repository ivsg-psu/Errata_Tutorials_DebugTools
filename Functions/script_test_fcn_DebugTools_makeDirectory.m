% script_test_fcn_DebugTools_makeDirectory.m
% tests fcn_DebugTools_makeDirectory.m

% REVISION HISTORY:
% 
% 2024_10_13 - sbrennan@psu.edu
% - wrote the code originally, 
%   % * using fcn_DataClean_loadRawDataFromDirectories as starter
% 
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_makeDirectory
%   % * TESTs 20001-20002 (W026, L016): FID in every form makes the
%   %   % folder and prints the same line (or nothing); wrong calls

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

%% Test 1: File query and simple print

directoryPath = fullfile(cd,'Junk','Junk','Junk');
assert(7~=exist(directoryPath,'dir'));

fcn_DebugTools_makeDirectory(directoryPath);

assert(7==exist(directoryPath,'dir'));
rmdir('Junk','s');


%% Test 2: fid set

directoryPath = fullfile(cd,'Junk','Junk','Junk');
assert(7~=exist(directoryPath,'dir'));

fid = 1;

fcn_DebugTools_makeDirectory(directoryPath,fid);

assert(7==exist(directoryPath,'dir'));
rmdir('Junk','s');


%% TEST case: every form of FID makes the folder and prints the same (W026, L016)
fprintf(1,'Figure 20001: TEST case: every form of FID makes the folder and prints the same\n');
% Each call makes its own new folder inside a temporary one, so no call
% finds its folder already made by an earlier call
testRoot = tempname;
callsToTry = {
    % call, whether it should print the "Successfully created" line
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder),               false   % no option
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, [])           false   % old positional form, empty
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, FID=[])       false   % Name=Value, empty
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, 1)            true    % old positional form
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, FID=1)        true    % Name=Value
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, 'FID', 1)     true    % 'Name',value pair
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, "FID", 1)     true    % "Name",value pair
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, fid=1)        true    % any case
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, -1)           false   % fast mode, old positional form
    @(thisFolder) fcn_DebugTools_makeDirectory(thisFolder, FID=-1)       false   % fast mode, Name=Value
    };
for ith_call = 1:size(callsToTry,1)
    thisFolder = fullfile(testRoot, sprintf('call%02d', ith_call), 'deeper');
    callToTry = callsToTry{ith_call,1};
    printedText = evalc('callToTry(thisFolder)');
    assert(isfolder(thisFolder), 'Call %d did not make the folder', ith_call);
    if callsToTry{ith_call,2}
        assert(strcmp(printedText, sprintf('Successfully created directory: %s\n', thisFolder)), ...
            'Call %d printed: %s', ith_call, printedText);
    else
        assert(isempty(printedText), 'Call %d should print nothing; printed: %s', ith_call, printedText);
    end
end
rmdir(testRoot, 's');

%% TEST case: wrong calls stop with an error (W026, L016)
fprintf(1,'Figure 20002: TEST case: wrong calls stop with an error\n');
testRoot = tempname;
thisFolder = fullfile(testRoot, 'neverMade');
% FID given both ways
assert(strcmp(fcn_INTERNAL_errorID(@() fcn_DebugTools_makeDirectory(thisFolder, 1, FID=1)), ...
    'DebugTools:makeDirectory:bothForms'));
% An option name with no value
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_makeDirectory(thisFolder, 'FID'))));
% An unknown option name
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_makeDirectory(thisFolder, Color=5))));
% Too many inputs
assert(~isempty(fcn_INTERNAL_errorID(@() fcn_DebugTools_makeDirectory(thisFolder, [], 4))));
% No wrong call made the folder
assert(~isfolder(testRoot));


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
