function UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, port, timeoutSecs, figNum, options)
%% fcn_DebugTools_timeQueryNTPserver
% Queries NTP server and returns the datetime in UTC. If computer not
% connected to the internet, returns NaN value.
%
% FORMAT:
%
%      UTCdatetime = fcn_DebugTools_timeQueryNTPserver(server, (Port=port), (TimeoutSecs=timeoutSecs), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_timeQueryNTPserver(server, (port), (timeoutSecs), (figNum)),
%      still works, for existing callers.
%
% INPUTS:
%
%      server: a char array listing which server to test, example: 'pool.ntp.org'
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      Port: an integer listing the port to use. Default is: 123
%
%      TimeoutSecs: a positive number listing how long to wait to timeout,
%      in seconds. Default is: 3
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Default is [].
%
% OUTPUTS:
%
%      UTCdatetime: the UTC time returned from the server, in datetime
%      format
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%
%     See the script: script_test_fcn_DebugTools_timeQueryNTPserver
%     for a full test suite.
%
% This function was written on 2026_01_19 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
% 
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - Wrote the code originally
%
% 2026_02_01 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_timeQueryNTPserver
%   % * Fixed wrong capitalization in function name
%
% 2026_10_12 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_timeQueryNTPserver
%   % * Added test to see if computer is connected to internet
%   % * Avoids crashes if no connection
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_timeQueryNTPserver
%   % * Both-form inputs (W026, KIT-D031): Port, TimeoutSecs and FigNum may
%   %   % be given as Name=Value options; the old positional (port),
%   %   % (timeoutSecs), (figNum) still work. Giving one input both ways is
%   %   % an error (DebugTools:timeQueryNTPserver:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_timeQueryNTPserver (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_timeQueryNTPserver (W039, Q128)
%   % * The Java classes are named in full (java.net.DatagramSocket...)
%   %   % instead of an import in the middle of the function, clearing a
%   %   % Code Analyzer message. No change to the results

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Add items here

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    server                                    % the NTP server, e.g. 'pool.ntp.org'
    port {mustBeNumeric} = []                 % OLD positional form, kept so existing calls still work
    timeoutSecs {mustBeNumeric} = []          % OLD positional form
    figNum {mustBeNumeric} = []               % OLD positional form
    options.Port {mustBeNumeric} = []         % NEW Name=Value form
    options.TimeoutSecs {mustBeNumeric} = []  % NEW Name=Value form
    options.FigNum {mustBeNumeric} = []       % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in a positional slot; it must stop with an error, not pass
end

% Merge the two forms (KIT-D031): use whichever was given for each input;
% giving one input both ways is an error, since it is not clear which one
% was meant
port        = fcn_INTERNAL_mergeForms('Port',        port,        options.Port);
timeoutSecs = fcn_INTERNAL_mergeForms('TimeoutSecs', timeoutSecs, options.TimeoutSecs);
figNum      = fcn_INTERNAL_mergeForms('FigNum',      figNum,      options.FigNum);

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if FigNum is given a value of
% -1, which is not a valid figure number.
flag_max_speed = 0;
if isequal(figNum,-1)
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
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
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
        % (The number of inputs is checked by MATLAB, from the arguments
        % block above.)

        % Check the server to be sure it is a text style
        fcn_DebugTools_checkInputsToFunctions(server, '_of_char_strings');

    end
end

% Does user want to specify the port input?
if isempty(port)
    port = 123; % Default is 123
end

% Does user want to specify the timeoutSecs input?
if isempty(timeoutSecs)
    timeoutSecs = 3; % Default is 3 seconds
end

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end


%% Main code starts here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if fcn_DebugTools_isThisComputerOnline
	% Build 48-byte NTP request: LI=0 VN=4 Mode=3 (client) -> 0x23
	req = uint8(zeros(48,1));
	req(1) = uint8(0x23);

	% Java UDP socket (portable across platforms). Full class names are
	% used instead of an import, which MATLAB runs at the start of the
	% function wherever it is written (W039)
	addr = java.net.InetAddress.getByName(server);
	sock = java.net.DatagramSocket();
	sock.setSoTimeout(int32(ceil(timeoutSecs*1000)));

	try
		% send request
		outPacket = java.net.DatagramPacket(req, numel(req), addr, int32(port));
		sock.send(outPacket);

		% receive response (48 bytes)
		buffer = javaArray('java.lang.Byte', 48); %#ok<NASGU>
		recvBuf = zeros(48,1,'int8');
		respPacket = java.net.DatagramPacket(recvBuf, int32(48));
		sock.receive(respPacket);
		data = typecast(int8(respPacket.getData()), 'uint8');  % 1x48 uint8

		% Transmit Timestamp is bytes 40..47 (1-based indexing)
		ts_sec = uint64(data(41)) * 2^24 + uint64(data(42)) * 2^16 + ...
			uint64(data(43)) * 2^8  + uint64(data(44));
		ts_frac = uint64(data(45)) * 2^24 + uint64(data(46)) * 2^16 + ...
			uint64(data(47)) * 2^8  + uint64(data(48));
		ntpSeconds = double(ts_sec) + double(ts_frac) / 2^32;

		% NTP epoch starts 1900-01-01; convert to POSIX time by subtracting offset
		% offset = seconds between 1900-01-01 and 1970-01-01 = 2208988800
		posixSeconds = ntpSeconds - 2208988800;
		UTCdatetime = datetime(posixSeconds, 'ConvertFrom', 'posixtime', 'TimeZone', 'UTC');
	catch ME
		sock.close();
		rethrow(ME);
	end

	sock.close();
else
	UTCdatetime = nan;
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
    disp(UTCdatetime)
    % Nothing to do here


end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function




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

%% fcn_INTERNAL_mergeForms
function mergedValue = fcn_INTERNAL_mergeForms(inputName, positionalValue, optionValue)
% One input given two ways (old positional, new Name=Value): use the one
% given; both given is an error
if ~isempty(positionalValue) && ~isempty(optionValue)
    error('DebugTools:timeQueryNTPserver:bothForms', ...
        '%s was given twice, as the old positional input (%s) and as %s=%s. Give it once, as %s=...', ...
        inputName, mat2str(positionalValue), inputName, mat2str(optionValue), inputName);
end
if isempty(positionalValue)
    mergedValue = optionValue;
else
    mergedValue = positionalValue;
end
end % Ends fcn_INTERNAL_mergeForms
