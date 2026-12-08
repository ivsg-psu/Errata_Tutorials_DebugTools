function labels = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, oldLabels, figNum, options)
% fcn_DebugTools_imagesAddLabelsInteractive - Prompt user to describe each image in a folder
%   The function is nonrecursive and skips unreadable files.
%
% FORMAT:
%
%      labels = fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory, oldLabels, (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_imagesAddLabelsInteractive(sourceDirectory,
%      oldLabels, (figNum)), still works, for existing callers.
%
% INPUTS:
%
%      sourceDirectory: path to source folder containing images
%
%      oldLabels: previous labels, to use as starters. If none exist, just
%      leave empty.
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: the figure number the images are shown in. Default is 1.
%      If set to -1, skips any input checking or debugging, and sets up
%      code to maximize speed (the images are still shown, in figure 1).
%
% OUTPUTS:
%
%      labels: N-by-4 cell array: {filename, image, description, isVehicle}
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%      fcn_DebugTools_getTypedInput
%
%      SCRIPTED ANSWERS, so a test can run with no person: one
%      description per image, listed first, e.g.
%      setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','a red car|a dry road'),
%      and cleared after with setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','').
%      An empty answer keeps the description from oldLabels.
%
% EXAMPLES:
%
% See the script: script_test_fcn_DebugTools_imagesAddLabelsInteractive
% for a full test suite.
%
% This function was written on 2026_01_26 by S. Brennan.
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

% REVISION HISTORY:
%
% 2026_01_26 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_imagesAddLabelsInteractive
% - first write of the code. used Copilot as starter.
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each description is read with fcn_DebugTools_getTypedInput (W025),
%   % so a test can give them from MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES.
%   % With a list set, the figure is made hidden and the Command Window
%   % is not cleared. With no list, a person types as before.
% - getTypedInput is called with CallerName=... (Name=Value, Q102: A)
% - Images are drawn into the figure's own axes, made once and cleared
%   % with cla for each image (imshow 'Parent' and title with the axes
%   % handle), not into whatever axes is current
% - In fcn_DebugTools_imagesAddLabelsInteractive
%   % * Both-form inputs (W026, KIT-D031): FigNum may be given as a
%   %   % Name=Value option; the old positional figNum still works. Giving
%   %   % both is an error (DebugTools:imagesAddLabelsInteractive:bothForms).
%   % * An arguments block names the inputs; narginchk and varargin are gone
%   % * Header: FigNum is the figure the images are shown in (it said
%   %   % "a FID number to print results")
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_imagesAddLabelsInteractive (W027 e)
%   % * Added the "IVSG template: function v1.0" line, as in the
%   %   % template's example files. No change to the code

% TO-DO:
% 2026_01_12 by Sean Brennan, sbrennan@psu.edu
% - (add items here)

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks beyond
% mustBeNumeric, so it adds little time to each call. The real input
% checks are in the gated section below, which can be skipped with
% FigNum=-1.
arguments
    sourceDirectory                      % folder with the images
    oldLabels                            % earlier labels, or [] for none
    figNum {mustBeNumeric} = []          % OLD positional form, kept so existing calls still work
    options.FigNum {mustBeNumeric} = []  % NEW Name=Value form
    % mustBeNumeric: text such as a lone 'FigNum' (a name with no value)
    % lands in the positional slot; it must stop with an error, not pass
end

% Merge the two forms of FigNum (KIT-D031): use whichever was given;
% giving both is an error, since it is not clear which one was meant
if ~isempty(figNum) && ~isempty(options.FigNum)
    error('DebugTools:imagesAddLabelsInteractive:bothForms', ...
        'FigNum was given twice, as the old positional input (%s) and as FigNum=%s. Give it once, as FigNum=...', ...
        mat2str(figNum), mat2str(options.FigNum));
end
if isempty(figNum)
    figNum = options.FigNum;
end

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

		% Check the sourceDirectory input, that it is string/char and a
		% folder
		fcn_DebugTools_checkInputsToFunctions(sourceDirectory, '_of_char_strings')
		fcn_DebugTools_checkInputsToFunctions(sourceDirectory, 'DoesDirectoryExist');

	end
end


% Check to see if user specifies figNum?
flag_do_plots = 0; %#ok<NASGU> % Default is to NOT show plots
if isempty(figNum) || (1 == flag_max_speed)
	figNum = 1; % Default: the images are shown in figure 1
else
	flag_do_plots = 1; %#ok<NASGU>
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Common image extensions (add more if needed)
exts = {'*.jpg','*.jpeg','*.png','*.gif','*.tif','*.tiff','*.bmp','*.pbm','*.pgm','*.ppm'};
files = [];
for i = 1:numel(exts)
	files = [files; dir(fullfile(sourceDirectory, exts{i}))]; %#ok<AGROW>
end

% Remove duplicates and sort
if isempty(files)
	labels = cell(0,4);
	return
end

[~, idx] = unique({files.name});
files = files(sort(idx));

% Prepare output
N = numel(files);
labels = cell(N,4);


% With scripted answers (a test: MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES set),
% the figure is made without showing it and the Command Window is not
% cleared, so a test runs without anything popping up
flag_scriptedAnswers = ~isempty(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'));
if flag_scriptedAnswers && ~ishandle(figNum)
	oldDefaultVisible = get(groot,'DefaultFigureVisible');
	set(groot,'DefaultFigureVisible','off');
	hFig = figure(figNum);
	set(groot,'DefaultFigureVisible',oldDefaultVisible);
else
	hFig = figure(figNum);
end
set(hFig,'Name','Image Labeling','NumberTitle','off');
clf(hFig);
axesHandle = axes(hFig); % one axes, cleared for each image

for k = 1:N
	fname = files(k).name;
	fpath = fullfile(sourceDirectory, fname);

	% Try read image
	try
		I = imread(fpath);
	catch
		warning('Skipping unreadable file: %s', fname);
		continue
	end
	Ioriginal = I;

	% Normalize grayscale to RGB for consistent display
	if ndims(I) == 2 %#ok<ISMAT>
		I = cat(3, I, I, I);
	elseif size(I,3) > 3
		I = I(:,:,1:3); % drop alpha if present (display on white not handled)
	end

	% Display
	cla(axesHandle);
	imshow(I, 'Parent', axesHandle);
	title(axesHandle, sprintf('File %d of %d: %s', k, N, fname), 'Interpreter', 'none');

	% Prompt for description
	default = '';
	flagDefaultExists = 0;
	if ~isempty(oldLabels)
		temp = find(strcmp(fname,oldLabels(:,1)),1,'first');
		if ~isempty(temp)
			default = sprintf(' (default is: %s)', oldLabels{temp,3});
			flagDefaultExists = 1;
		end
	end
	
	isVehicle = ~contains(fname,'NoSlip','IgnoreCase',true);

	if ~flag_scriptedAnswers
		eval(cat(2,'cl','c')); % clears the Command Window for the person
	end
	if isVehicle
		prefix = 'This is a vehicle.';
	else
		prefix = 'This is NOT a vehicle.';
	end
	prompt = sprintf('%s Enter description for "%s"%s: ', prefix, fname, default);
	desc = fcn_DebugTools_getTypedInput(prompt, CallerName='imagesAddLabelsInteractive');
	if isempty(desc) && (flagDefaultExists == 1)
		desc = oldLabels{temp,3};
	end


	% labels: N-by-4 cell array: {filename, image, description, isVehicle}
	labels{k,1} = fname;
	labels{k,2} = Ioriginal;
	labels{k,3} = desc; 
	labels{k,4} = isVehicle; 
end

if ishandle(hFig)
	close(hFig);
end

% Remove any rows for skipped unreadable files (if any were skipped)
validIdx = ~cellfun(@isempty, labels(:,1));
labels = labels(validIdx, :);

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

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends the main function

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



