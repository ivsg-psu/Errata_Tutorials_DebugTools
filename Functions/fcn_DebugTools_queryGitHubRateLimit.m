function [remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit(varargin)
%% fcn_DebugTools_queryGitHubRateLimit
% How many GitHub API requests are left?
%
%   GitHub's REST API allows only 60 requests per hour to computers that
%   are not signed in, counted per network address. Every computer behind
%   the same router (for example, a whole classroom) shares those 60.
%   This function asks GitHub how many are left this hour, and when the
%   count starts again. Asking does not use up a request (GitHub's
%   documentation: "Accessing this endpoint does not count against your
%   REST API rate limit").
%
% FORMAT:
%
%    [remaining, resetTime, limit] = fcn_DebugTools_queryGitHubRateLimit((figNum))
%
% INPUTS:
%
%     (optional inputs)
%
%     figNum: any number that acts somewhat like a figure number output.
%     If given, the result is printed. -1 means fast mode (no checks, no
%     printing).
%
% OUTPUTS:
%
%     remaining: the number of API requests left this hour for this
%     network address. NaN if GitHub could not be asked (no network, or
%     GitHub did not answer); the function never throws an error.
%
%     resetTime: when the count starts again, as a datetime in this
%     computer's time zone. NaT if unknown.
%
%     limit: the number allowed per hour (60 when not signed in). NaN if
%     unknown.
%
%     For tests only: if the environment variable
%     MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING holds a number,
%     GitHub is not asked; remaining is that number, limit is 60, and
%     resetTime is 30 minutes from now. This lets tests check what the
%     installer does near the limit without using up any requests.
%
% DEPENDENCIES:
%
%    (none)
%
% EXAMPLES:
%
%     [remaining, resetTime] = fcn_DebugTools_queryGitHubRateLimit(1)
%
% This function was written on 2026_12_04 by Sean Brennan (drafted with
% Claude), for W010.
%
% Questions or comments? contact sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_12_04 by Sean Brennan (drafted with Claude)
% - first write of function (W010). A copy of its main code is in
%   fcn_DebugTools_autoInstallRepos (fcn_INTERNAL_queryGitHubRateLimit),
%   which checks the count before contacting GitHub.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_queryGitHubRateLimit (W042)
%   % * Header: the title line names the file exactly, and the "IVSG
%   %   % template: function v1.0" line is added. No change to the code

% TO-DO:
% 2026_12_04 by Sean Brennan (drafted with Claude)
% - (none yet)

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MAX_NARGIN = 1; % The largest Number of argument inputs to the function
flag_max_speed = 0;
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; %     % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS");
    MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG = getenv("MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_DEBUGTOOLS_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
end

%% check input arguments
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if 0 == flag_max_speed
    if flag_check_inputs == 1
        % Are there the right number of inputs?
        narginchk(0,MAX_NARGIN);
    end
end

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && (MAX_NARGIN == nargin)
    temp = varargin{end};
    if ~isempty(temp)
        figNum = temp; %#ok<NASGU>
        flag_do_plots = 1;
    end
end

%% Start of main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%See: http://patorjk.com/software/taag/#p=display&f=Big&t=Main
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

% Unknown until GitHub answers
remaining = NaN;
resetTime = NaT;
limit = NaN;

% Tests can fake the count, so that the near-the-limit cases can be
% checked without using up real requests
fakeRemaining = getenv('MATLABFLAG_DEBUGTOOLS_TEST_RATELIMIT_REMAINING');
if ~isempty(fakeRemaining)
    remaining = str2double(fakeRemaining);
    limit = 60;
    resetTime = datetime('now','TimeZone','local') + minutes(30);
else
    try
        % "Connection: close": a new connection every time (B002)
        options = weboptions('Timeout', 10, 'HeaderFields', {'Connection','close'});
        rateStruct = webread('https://api.github.com/rate_limit', options);
        remaining = double(rateStruct.resources.core.remaining);
        limit = double(rateStruct.resources.core.limit);
        % GitHub gives the reset time in seconds since 1970 (UTC)
        resetTime = datetime(double(rateStruct.resources.core.reset), 'ConvertFrom', 'posixtime', 'TimeZone', 'UTC');
        resetTime.TimeZone = 'local';
    catch
        % No answer: the outputs stay unknown (NaN, NaT)
    end
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots
    if isnan(remaining)
        fprintf(1,'GitHub API requests remaining: unknown (GitHub could not be asked)\n');
    else
        fprintf(1,'GitHub API requests remaining: %d of %d this hour; the count starts again at %s\n', ...
            remaining, limit, char(resetTime, 'HH:mm'));
    end
end % Ends the flag_do_plot if statement

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends the function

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
