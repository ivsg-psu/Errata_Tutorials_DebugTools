% script_test_fcn_DebugTools_findLatestGitHubRelease
% Tests: fcn_DebugTools_findLatestGitHubRelease
%
% IVSG template: test script v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2025_11_07 by Sean Brennan, sbrennan@psu.edu
% - first write of script, using
%   % * the VGraph library's addObstacle test script as a starter
% 
% 2025_11_11 by Sean Brennan, sbrennan@psu.edu
% - added fastmode testing 
% 
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_12_03 by Sean Brennan (drafted with Claude)
% - W005: TEST 20001 checks the tag comes from the releases web page
%   (Source 'redirect'), printing GitHub's API count before and after;
%   fail case for a repo that does not exist
% - Section 20001's old commented-out placeholder replaced
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_findLatestGitHubRelease (W027 e)
%   % * Added the "IVSG template: test script v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: show an example query (verbose)
figNum = 10001;
titleString = sprintf('DEMO case: show an example query (verbose)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';
latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, (figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(latestRelease));

% Check variable sizes
assert(size(latestRelease,1)==1); 
assert(size(latestRelease,2)==1); 

% Make sure plot opened up
assert(isequal(get(gcf,'Number'),figNum));


%% DEMO case: show an example query (not verbose)
figNum = 10002;
titleString = sprintf('DEMO case: show an example query (not verbose)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';
latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, ([]));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isstruct(latestRelease));

% Check variable sizes
assert(size(latestRelease,1)==1); 
assert(size(latestRelease,2)==1); 

% Make sure plot opened up
assert(isequal(get(gcf,'Number'),figNum));

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: the tag comes from the releases web page, not the API (W005)
figNum = 20001;
titleString = sprintf('TEST case: the tag comes from the releases web page, not the API (W005)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% GitHub's API allows 60 requests per hour per network address, shared by
% every computer behind the same router (a whole classroom). The function
% should read the tag from the redirect of the web page
% github.com/<owner>/<repo>/releases/latest instead, which is not counted.
% GitHub's count is printed before and after (reading it is free), but
% not asserted: other programs on this network may use requests meanwhile.
owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';
remainingBefore = fcn_INTERNAL_apiRequestsRemaining();
latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, ([]));
remainingAfter = fcn_INTERNAL_apiRequestsRemaining();
fprintf(1,'\tGitHub API requests remaining (all users on this network): %d before, %d after\n', remainingBefore, remainingAfter);

% Check the redirect path was used, and its result
assert(isstruct(latestRelease));
assert(strcmp(latestRelease.Source, 'redirect'));
assert(startsWith(latestRelease.tag_name, 'PlotRoad_'));
assert(contains(latestRelease.html_url, ['/releases/tag/' latestRelease.tag_name]));


%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';
latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, ([]));

% Check variable types
assert(isstruct(latestRelease));

% Check variable sizes
assert(size(latestRelease,1)==1); 
assert(size(latestRelease,2)==1); 

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);


owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';
latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, (-1));

% Check variable types
assert(isstruct(latestRelease));

% Check variable sizes
assert(size(latestRelease,1)==1); 
assert(size(latestRelease,2)==1); 

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of pre-calculation versus post-calculation versus a fast variant
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

owner = 'ivsg-psu';
repo = 'FieldDataCollection_VisualizingFieldData_PlotRoad';

Niterations = 10;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations
    latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, ([]));
end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;
for ith_test = 1:Niterations
    latestRelease = fcn_DebugTools_findLatestGitHubRelease(owner, repo, (-1));
end
fast_method = toc;

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
figure(373737);
clf;
hold on;

X = categorical({'Normal mode','Fast mode'});
X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method fast_method ]*1000/Niterations;
bar(X,Y)
ylabel('Execution time (Milliseconds)')


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));



%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG

%% Fail conditions
if 1==0
    %% FAIL case: a repo that does not exist
    % The web page gives no tag, so the API is asked (uses 1 of the 60
    % hourly requests), and the API's "Not Found" becomes an error.
    latestRelease = fcn_DebugTools_findLatestGitHubRelease('ivsg-psu', 'This_Repo_Does_Not_Exist', ([]));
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

%% fcn_INTERNAL_apiRequestsRemaining
function remaining = fcn_INTERNAL_apiRequestsRemaining()
% GitHub's count of API requests left this hour for this network address.
% Reading it does not use up a request (GitHub's documentation). NaN if
% it cannot be read.
try
    rateStruct = webread('https://api.github.com/rate_limit', weboptions('Timeout', 10));
    remaining = rateStruct.resources.core.remaining;
catch
    remaining = NaN;
end
end % Ends fcn_INTERNAL_apiRequestsRemaining