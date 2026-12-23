function varargout = fcn_DebugTools_checkInputsToFunctions(...
    variable, variableTypeString, requiredLength, figNum, options)

% fcn_DebugTools_checkInputsToFunctions
% Checks the variable types commonly used in the codes to ensure
% they are correctly formed.
%
% NOT FOR NEW CODE (since 2026-12-22): new functions should check their
% inputs with MATLAB's own tools, which are much faster: an arguments block
% and functions such as mustBeNumeric or validateattributes. This function
% keeps working, unchanged, for the code that already calls it.
%
% This is a template function which is built for each class of functions. 
% It is typically called at the top of most functions in a particular 
% class. The input is a variable and a string defining the "type" of the 
% variable. This function checks to see that they are compatible. For 
% example, say there is a 'column_vector' type of variables used in the 
% function that is always a N x 1 array; if someone had a variable called 
% "test_example", one could check that this fit the 'column_vector' type 
% by calling 
% fcn_DebugTools_checkInputsToFunctions(test_example,'column_vector'). This 
% function would then check that the array was N x 1, and if it was not, 
% it would send out an error warning.
% 
% FORMAT:
%
%    fcn_DebugTools_checkInputsToFunctions(variable, variableTypeString, ...
%        (RequiredLength=requiredLength), (LikeStructure=templateStructure), ...
%        (FigNum=figNum))
%
%    AllowableInputs = fcn_DebugTools_checkInputsToFunctions([], '')
%
%      Any call with an output returns the list of allowable types and
%      checks nothing; ([], '') is the shortest such call. (Before
%      2026-12-08 it could be called with no inputs; the first two inputs
%      are now required, D086.)
%
%      Optional inputs are given as Name=Value pairs. Any option not given
%      takes its default. The older positional form,
%      fcn_DebugTools_checkInputsToFunctions(variable, variableTypeString,
%      (requiredLength or templateStructure), (figNum)), still works, for
%      existing callers: there the 3rd input is the row count, or the
%      template structure for the 'likestructure' type.
%
% INPUTS:
%
%     variable: the variable to check
%
%     variableTypeString: a character array naming the variable type to
%     check, for example '2column_of_numbers'. Call the function with an
%     output to get the list of allowable types (see FORMAT).
%
%     NaN: every column type ('Ncolumn_of_...', 'NorMcolumn_of_...',
%     'NorMorecolumn_of_...') REFUSES NaN values, '_of_numbers' included,
%     except the '_of_mixed' form. Where NaN is expected (NaN rows that
%     separate pieces of a path, "no value" cells in a table), use for
%     example '1column_of_mixed' or '2column_of_mixed'.
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%     RequiredLength: an integer N, giving an error if the input variable
%     does not have N rows. Or a row vector [A B]: if B is greater than A,
%     the variable must have A rows or more; if B is less than A, A rows
%     or fewer; if B = A, exactly A rows (the same as giving A). Default
%     is [], no row check.
%
%     LikeStructure: for the 'likestructure' type only, the template
%     structure whose fields the variable must have. Default is [].
%     Give RequiredLength or LikeStructure, not both.
%
%     FigNum: if set to -1, skips the checks of this function's own
%     inputs (the check asked for still runs). Nothing is plotted.
%     Default is [].
%
%     Giving the same input both ways (by position and by name) is an
%     error (DebugTools:checkInputsToFunctions:bothForms).
%
%
% OUTPUTS:
% 
%     (optional outputs)
%
%     AllowableInputs: This is a structure output that lists all the 
%     allowable types, and a description of each. As well, if an output 
%     argument is specified, the same information is printed within the 
%     workspace.
% 
% 
% DEPENDENCIES:
% 
%    (none)
% 
% EXAMPLES:
% 
% See the script: script_test_fcn_DebugTools_checkInputsToFunctions
% for a full test suite and extensive list of working examples.
% 
% This function was written on 2021_12_12 by S. Brennan by modifying the
% similar function from the MapGen class.
%
% Questions or comments? contact sbrennan@psu.edu
%
% IVSG template: function v1.0 (2026-11-29)

%
% REVISION HISTORY:
% 
% 2021_12_12 by Sean Brennan, sbrennan@psu.edu
% - first write of function
% 
% 2022_04_03 by Sean Brennan, sbrennan@psu.edu
% - added Path variable types
% 
% 2023_01_16 by Sean Brennan, sbrennan@psu.edu
% - added narginchk
% - fixed dbstack error to match error to source function
% - added char type
% - added string type
% - improved documentation
% 
% 2025_07_10 by Sean Brennan, sbrennan@psu.edu
% - added NorMorecolumn_of_numbers type and tests
% - added structure comparison to see if bug with structure testing
% - commented out traversal and traversals type to deprecate Path library
%    usage of these
% - added numeric testing
% - updated output options listing
% 
% 2025_07_18 by Sean Brennan, sbrennan@psu.edu
% - added positive and strictly positive variable checking to
%    checkInputsToFunctions
% 
% 2025_11_06 by Sean Brennan, sbrennan@psu.edu
% - updated header and input checking to current format
% - updated plotting flag name, for consistency
%    % * from flag_do_plot
%    % * to flag_do_plots
% - changed input variable name for consistency
%    % * from variable_type_string
%    % * to variableTypeString
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
% - Fixed variable naming for clarity:
%   % * fig_+num to figNum
%
% 2025_12_18 by Sean Brennan, sbrennan@psu.edu
% - In fcn_DebugTools_checkInputsToFunctions
%   % * Added char_string format checks
%   % * Added squarematrix format checks
%   % * Fixed bug in integer checking where not all elements were tested
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkInputsToFunctions (W026 C, W044, B019)
%   % * Both-form inputs (KIT-D031, D083, D084): the 3rd input may be
%   %   % given as RequiredLength=... (a row count) or LikeStructure=...
%   %   % (the 'likestructure' template), and figNum as FigNum=...; the
%   %   % old positional inputs still work. Giving one both ways, or
%   %   % RequiredLength and LikeStructure together, is an error
%   %   % (DebugTools:checkInputsToFunctions:bothForms). A misspelled
%   %   % option name stops with ...:textThirdInput, which says so
%   % * An arguments block names the inputs; narginchk and varargin are gone.
%   %   % The first two inputs are required (D086), so the list of types
%   %   % is now got with an output and two inputs: ([], '')
%   % * B019 fixed: the 3rd input is used whether or not a 4th is given
%   %   % (before, only 3-input calls used it); [] means no row check
%   % * Faster (W044, D085), with the same checks and messages: the error
%   %   % stack (dbstack) is read only when an error is thrown; the type
%   %   % text is read with regexp instead of digitsPattern; the default
%   %   % flags are built once and kept
%   % * Header names the file on the first line, and has the
%   %   % "IVSG template: function v1.0" line (W042)
%
% 2026_12_09 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkInputsToFunctions (W043)
%   % * Error messages name the input "given" when the caller passed a
%   %   % value or an expression, not a variable: they read "The  input
%   %   % must be ..." with the name missing. A named variable is still
%   %   % named. The two "Need to set ... number of columns" messages say
%   %   % "for the <name> input" (they said "variable type", but gave the
%   %   % name)
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkInputsToFunctions (W048, VDClass W081)
%   % * The NaN error names the first row holding a NaN and the type
%   %   % text that allows NaN, e.g. "use the '_of_mixed' form of this
%   %   % type: '1column_of_mixed'". The check itself is unchanged
%   % * The header and the list of types say plainly that every column
%   %   % type refuses NaN except the '_of_mixed' form
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkInputsToFunctions (W045, Q127)
%   % * A warning (DebugTools:checkInputsToFunctions:unknownTypePart)
%   %   % when part of the type text is read by no rule, e.g. the "s" in
%   %   % '1columns_of_numbers' or 'nonzero_': that part was, and still
%   %   % is, ignored. Once per type text per MATLAB session; skipped in
%   %   % fast mode. The same inputs pass and fail as before
%   % * Code Analyzer messages cleared (W039): isscalar for the exact-row
%   %   % test; a line pragma the file-wide one already covers taken out
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_DebugTools_checkInputsToFunctions (W069, Q157)
%   % * Header: marked "not for new code". No change to the code

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - fill in to-do items here.

% Declare the inputs. This block only names the inputs and sets the
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call (about 5 us, measured 2026-12-08).
% The first two inputs are REQUIRED on purpose (D086): MATLAB reads text
% in an optional input as an option name when it matches the start of one,
% so an optional type 'likestructure' would be read as LikeStructure=...,
% and a text variable such as 'F' as FigNum=... Required inputs are always
% taken by position.
arguments
    variable                      % the variable to check
    variableTypeString            % the type to check it against
    requiredLength = []           % OLD positional 3rd input: row count, or the 'likestructure' template
    figNum = []                   % OLD positional 4th input
    options.RequiredLength = []   % NEW Name=Value form: row count, N or [A B]
    options.LikeStructure = []    % NEW Name=Value form: the 'likestructure' template
    options.FigNum = []           % NEW Name=Value form
end

% Merge the two forms (KIT-D031): use whichever was given. Giving one
% input both ways is an error, since it is not clear which was meant.
% RequiredLength and LikeStructure both fill the old 3rd input, so only
% one of them may be given. "Given" means anything but the numeric []
% default: an EMPTY structure array, such as struct('id',{}), is a real
% 'likestructure' template and counts as given.
if fcn_INTERNAL_isGiven(options.RequiredLength) && fcn_INTERNAL_isGiven(options.LikeStructure)
    error('DebugTools:checkInputsToFunctions:bothForms', ...
        'RequiredLength and LikeStructure were both given. Give one: RequiredLength for a row count, LikeStructure for the ''likestructure'' template.');
end
if fcn_INTERNAL_isGiven(options.RequiredLength)
    thirdInputByName = options.RequiredLength;
else
    thirdInputByName = options.LikeStructure;
end
if fcn_INTERNAL_isGiven(requiredLength) && fcn_INTERNAL_isGiven(thirdInputByName)
    error('DebugTools:checkInputsToFunctions:bothForms', ...
        'The 3rd input was given twice, by position and as RequiredLength=... or LikeStructure=... Give it once, by name.');
end
if ~fcn_INTERNAL_isGiven(requiredLength)
    requiredLength = thirdInputByName;
end
if ~isempty(figNum) && ~isempty(options.FigNum)
    error('DebugTools:checkInputsToFunctions:bothForms', ...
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
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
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
    debug_figNum = 999978;
else
    debug_figNum = [];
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

        if nargin>=2
            % Check the variableTypeString input, make sure it is characters
            if ~ischar(variableTypeString)
                error('The variableTypeString input must be a character type, for example: ''Path'' ');
            end
        end

        % The 3rd input is never text. Text there means an option name
        % MATLAB did not recognise (misspelled, e.g. RequiredLenght=3, or
        % a name with no value): MATLAB then passes the name itself as
        % the 3rd input and its value as the 4th (W026 plan 8.6.2).
        if ischar(requiredLength) || isstring(requiredLength)
            error('DebugTools:checkInputsToFunctions:textThirdInput', ...
                'The 3rd input is the text ''%s''. It must be a row count (RequiredLength=...) or a template structure (LikeStructure=...). Is an option name misspelled, or given without a value?', ...
                char(requiredLength));
        end

        % LikeStructure= is only for the 'likestructure' type
        if fcn_INTERNAL_isGiven(options.LikeStructure) && ~strcmpi(variableTypeString,'likestructure')
            error('DebugTools:checkInputsToFunctions:likeStructureType', ...
                'LikeStructure=... is only used with the ''likestructure'' type, not ''%s''. For a row count, use RequiredLength=...', ...
                variableTypeString);
        end

    end
end

% Check to see if user specifies figNum?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end

% Setup figures if there is debugging
if flag_do_debug
    fig_debug = 159; 
else
    fig_debug = []; %#ok<*NASGU>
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


% Check to see if output argument given
if nargout>0
    varargout{1}= INTERNAL_fcn_showPossibleFields;
    return
end

% Grab the variable name. inputname gives '' when the caller passed a
% value or an expression (5, varargin{1}, options.X) rather than a variable;
% the messages then say "The given input ..." rather than "The  input ..."
% with the name missing (W043)
variable_name = inputname(1);
if isempty(variable_name)
    variable_name = 'given';
end

% Set default flags all to "off" mode
flags = INTERNAL_fcn_setDefaultFlagsToOff;

% See if special inputs, for example if the user is using the 3rd input
% (RequiredLength or LikeStructure) to specify greater than, less than,
% equal conditions, etc. Used whether or not a 4th input follows (B019:
% before 2026-12-08 only 3-input calls used it). The numeric [] means no
% row check; an empty structure array is still a template.
if fcn_INTERNAL_isGiven(requiredLength)
    flags.third_input = requiredLength;
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = requiredLength; % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end

% Grab flag settings for current input
flags = INTERNAL_fcn_setFlagsByType(flags,variableTypeString);

% Warn (once per type text) when part of the type text is read by no rule,
% e.g. the "s" in '1columns_of_numbers': that part is then silently not
% checked (W045). Skipped in fast mode and when input checks are off.
if (0==flag_max_speed) && (1==flag_check_inputs)
    fcn_INTERNAL_warnUnknownTypePart(variableTypeString);
end

% Check that variable meets requirements
INTERNAL_confirmVariable(flags,variable,variable_name);


%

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
    % Nothing to plot here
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


function flags = INTERNAL_fcn_setDefaultFlagsToOff %#ok<*DEFNU>
% Set default flags all to "off" mode. The defaults never change, so they
% are built on the first call and kept (W044: building them took about
% 13% of each call).
persistent defaultFlags
if ~isempty(defaultFlags)
    flags = defaultFlags;
    return
end
flags.check_if_isnumeric = 0; % Check to see if isnumeric
flags.check_if_positive = 0; % Check to see if number is greater than or equal to zero
flags.check_if_strictly_positive = 0; % Check to see if number is greater than zero, and not zero
flags.check_if_squarematrix = 0; % Check to see if input is a square matrix
flags.check_required_columns  = 0; % Check the number of columns
flags.minNrequiredcolumns  = 0; % No check
flags.maxNrequiredcolumns  = 0; % No check
flags.check_if_noNaN = 0; % Check that there are no NaN 
flags.check_if_numeric = 0; % Check that the variable is numeric
flags.check_if_integer = 0; % Check that the variable is an integer
flags.check_if_char = 0; % Check that the variable is a character
flags.check_if_string = 0; % Check that the variable is a string
flags.check_if_char_string = 0; % Check that the variable is either a character or a string
flags.check_if_doesFileExist = 0; % Check that the variable is an existing file
flags.check_if_doesDirectoryExist = 0; % Check that the variable is an existing directory
flags.check_requiredRowLength = 0;     % Don't check for required length
flags.rowLengthRangeRequired = [0 0]; % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
flags.check_likeStructure = 0; % Check that result is like a particular structure
template_structure = ...
    struct(...
    'vertices',[],...
    'xv',[],...
    'yv',[],...
    'distances',[],...
    'mean',[],...
    'area',[],...
    'max_radius',[]);
flags.structureToBeLike = template_structure;
flags.structureToBeLikeName = 'polytopes';
flags.third_input = [];
flags.typeText = ''; % The type text checked (Path aliases already turned into column types), for messages
defaultFlags = flags;
end % Ends INTERNAL_fcn_setDefaultFlagsToOff

%%
function flags = INTERNAL_fcn_setFlagsByType(flags, variableTypeString)

flag_pattern_was_matched = 0;

% A string type ("...") is read as characters, so that the digit of
% "2column_of" can be taken out below. (Only reachable in fast mode: in
% normal mode a string type is refused before this.)
if isstring(variableTypeString)
    variableTypeString = char(variableTypeString);
end

% Convert path library variable types into regular queries
if strcmp(variableTypeString,'station')
    variableTypeString = '1column_of_numbers';
end
if strcmp(variableTypeString,'stations')
    variableTypeString = '1column_of_numbers';
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = [2 3];  % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end
if strcmp(variableTypeString,'path')
    variableTypeString = '2column_of_numbers';
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = [2 3];  % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end
if strcmp(variableTypeString,'path2or3D')
    variableTypeString = '2or3column_of_numbers';
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = [2 3];  % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end
if strcmp(variableTypeString,'elevated_path')
    variableTypeString = '3column_of_numbers';
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = [2 3];  % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end
if strcmp(variableTypeString,'paths')
    variableTypeString = '2column_of_numbers';
    flags.check_requiredRowLength = 1;     % Must check for required length
    flags.rowLengthRangeRequired = [3 4];  % Set to [x y]. Variable must be x or greater if y>x, =x if y=x, x or less if y<x
end
if strcmpi(variableTypeString,'likestructure')
    flags.check_likeStructure = 1; % Check that result is like a particular structure
    template_structure = flags.third_input; % This is where the 3rd input is stored
    if ~isstruct(template_structure)
        error('A structure type is expected as an argument for the ''likestructure'' check');
    end
    flags.structureToBeLike = template_structure;
    flags.structureToBeLikeName = 'user-defined';
    flags.check_requiredRowLength = 0;     % Override the flag by 3-argument input, since it is a structure
    flag_pattern_was_matched = 1;
end
if strcmpi(variableTypeString,'traversal')
    flags.check_likeStructure = 1; % Check that result is like a particular structure
    template_structure = ...
        struct(...
        'X',[],...
        'Y',[],...
        'Z',[],...
        'Station',[]);
    flags.structureToBeLike = template_structure;
    flags.structureToBeLikeName = 'traversal';
    flag_pattern_was_matched = 1;
end
if strcmpi(variableTypeString,'traversals')
    flags.check_likeStructure = 0; % Do NOT check that this is a structure
    template_structure = ...
        struct(...
        'X',[],...
        'Y',[],...
        'Z',[],...
        'Station',[]);
    flags.structureToBeLike = template_structure;
    flags.structureToBeLikeName = 'traversals';
    flag_pattern_was_matched = 1;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% End of special cases - start of general cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Check the "Ncolumn_of" pattern, where N is a digit. Read with regexp,
% which finds the same text as the digitsPattern used before 2026-12-08
% but takes a fraction of the time (W044).
match_result = regexp(variableTypeString,'\dcolumn_of','match','once');
if ~isempty(match_result)
    ncols_max = str2double(match_result(1));

    % Check for NorMcolumn_of format
    match_result = regexp(variableTypeString,'\dor\dcolumn_of','match','once');
    if ~isempty(match_result)
        ncols_min = str2double(match_result(1));
    else
        ncols_min = ncols_max;
    end
    
    flags.check_if_isnumeric = 1; % Must be a number
    flags.check_required_columns  = 1; % Check the number of columns
    flags.minNrequiredcolumns  = ncols_min; % Must be 1 columns
    flags.maxNrequiredcolumns  = ncols_max; % Must be 1 columns
    flags.check_if_noNaN = 1; % Check that there are no NaN
    
    flag_pattern_was_matched = 1;
end

% Check the "NorMorecolumn_of" pattern, where N is a digit
match_result = regexp(variableTypeString,'\dorMorecolumn_of','match','once');
if ~isempty(match_result)

    ncols_min = str2double(match_result(1));
    ncols_max = inf;

    flags.check_if_isnumeric = 1; % Must be a number
    flags.check_required_columns  = 1; % Check the number of columns
    flags.minNrequiredcolumns  = ncols_min; % Must be 1 columns
    flags.maxNrequiredcolumns  = ncols_max; % Must be 1 columns
    flags.check_if_noNaN = 1; % Check that there are no NaN
    
    flag_pattern_was_matched = 1;
end



% positive_XXX and strictlypositive_XXX
pattern = 'positive_';
if contains(variableTypeString,pattern)
    flags.check_if_positive = 1;
    flag_pattern_was_matched = 1;

    pattern = 'strictlypositive_';
    if contains(variableTypeString,pattern)
        flags.check_if_positive = 0; % No need to check this also
        flags.check_if_strictly_positive = 1; 
    end
end

% squarematrix_XXX
pattern = 'squarematrix_';
if contains(variableTypeString,pattern)
    flags.check_if_squarematrix = 1;
    flag_pattern_was_matched = 1;
end

% XXX_of_numbers
pattern = '_of_numbers';
if contains(variableTypeString,pattern)
    flags.check_if_numeric = 1; % Check that the variable is numeric
    flag_pattern_was_matched = 1;
end

% XXX_of_integers
pattern = '_of_integers';
if contains(variableTypeString,pattern)
    flags.check_if_integer = 1; % Check that the variable is an integer
    flag_pattern_was_matched = 1;
end

% XXX_of_mixed
pattern = '_of_mixed';
if contains(variableTypeString,pattern)
    flags.check_if_noNaN = 0; % Removes check that it be numeric
    flag_pattern_was_matched = 1;
end

% XXX_of_chars
pattern = '_of_chars';
if contains(variableTypeString,pattern)
    flags.check_if_char = 1; % Check that the variable is a char
    flag_pattern_was_matched = 1;
end

% XXX_of_strings
pattern = '_of_strings';
if contains(variableTypeString,pattern)
    flags.check_if_string = 1; % Check that the variable is a string
    flag_pattern_was_matched = 1;
end

% XXX_of_char_strings
pattern = '_of_char_strings';
if contains(variableTypeString,pattern)
    flags.check_if_char_string = 1; % Check that the variable is a string
    flag_pattern_was_matched = 1;
end

% DoesFileExist
pattern = 'DoesFileExist';
if contains(variableTypeString,pattern)
    flags.check_if_doesFileExist = 1; % Check that the variable is an existing file
    flag_pattern_was_matched = 1;
end

% DoesDirectoryExist
pattern = 'DoesDirectoryExist';
if contains(variableTypeString,pattern)
    flags.check_if_doesDirectoryExist = 1; % Check that the variable is an existing directory
    flag_pattern_was_matched = 1;
end

% polytopes
if strcmpi(variableTypeString,'polytopes')
    flags.check_likeStructure = 1; % Check that result is like a particular structure
    template_structure = ...
        struct(...
        'vertices',[],...
        'xv',[],...
        'yv',[],...
        'distances',[],...
        'mean',[],...
        'area',[],...
        'max_radius',[]);
    flags.structureToBeLike = template_structure;
    flags.structureToBeLikeName = 'polytopes';
    flag_pattern_was_matched = 1;
end

% mixedset
if strcmpi(variableTypeString,'mixedset')
    flags.check_likeStructure = 1; % Check that result is like a particular structure
    template_structure = ...
        struct(...
        'name',[],...
        'settings',[],...
        'AABB',[]);
    flags.structureToBeLike = template_structure;
    flags.structureToBeLikeName = 'mixedset';
    flag_pattern_was_matched = 1;
end

if 0==flag_pattern_was_matched
    error('The variable type: %s is not defined in context of error checking.',variableTypeString);
end

% Keep the type text, so an error message can suggest a fix (W048)
flags.typeText = variableTypeString;

end % Ends INTERNAL_fcn_setFlagsByType

%% 
function INTERNAL_confirmVariable(flags,variable,variable_name)

% The error's stack (dbstack) is read only when an error is thrown, in
% fcn_INTERNAL_throwError, so the error still points at the function that
% asked for the check (W044: reading it on every call took about 13% of
% the time).
errorStruct.message = 'MyComponent:incorrectType';
errorStruct.identifier = 'MyFunction:fileNotFound';

% Numeric?
if flags.check_if_isnumeric   
    if ~isnumeric(variable)
        errorStruct.message =sprintf('The %s input must be numeric.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Positive?
if flags.check_if_positive   
    if any(variable<0,'all')
        errorStruct.message =sprintf('The %s input must be positive, e.g. greater than or equal to zero.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Strictly positive?
if flags.check_if_strictly_positive   
    if any(variable<=0,'all')
        errorStruct.message =sprintf('The %s input must be strictly positive, e.g. greater than zero and not equal to zero.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Squarematrix?
if flags.check_if_squarematrix  
    if size(variable,1)~=size(variable,2)
        errorStruct.message =sprintf('The %s input must be square, e.g. the number of rows must equal the number of columns.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% NaN?
% Every column type ("Ncolumn_of_...") refuses NaN, except the "_of_mixed"
% form. NaN is often wanted in IVSG data (rows that separate pieces of a
% path, "no value" cells in a table), so the message says which row holds
% the first NaN and which type text allows it (W048, VDClass W081).
if flags.check_if_noNaN
    if any(isnan(variable),'all')
        firstNaNRow = find(any(isnan(variable(:,:)),2),1);
        mixedTypeText = regexprep(flags.typeText,'_of_[A-Za-z_]+$','_of_mixed');
        if strcmp(mixedTypeText, flags.typeText) || ~contains(mixedTypeText,'_of_mixed')
            mixedTypeText = '1column_of_mixed';  % e.g. for a type with no "_of_" ending
        end
        errorStruct.message =sprintf(['The %s input must have no NaN values, but row %d holds one. ' ...
            'If NaN is expected here (gaps, separators, ''no value'' cells), ' ...
            'use the ''_of_mixed'' form of this type: ''%s''.'], ...
            variable_name, firstNaNRow, mixedTypeText);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Numeric?
if flags.check_if_numeric
    if any(~isnumeric(variable),'all')        
        errorStruct.message =sprintf('The %s input must be numeric.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Integer?
if flags.check_if_integer   
    if ~all(round(variable)==variable, 'all')        
        errorStruct.message =sprintf('The %s input must be an integer.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Character?
if flags.check_if_char   
    if ~ischar(variable)
        errorStruct.message =sprintf('The %s input must be a character.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% String?
if flags.check_if_string   
    if ~isstring(variable)
        errorStruct.message =sprintf('The %s input must be a string.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% Charstring?
if flags.check_if_char_string   
    if ~isstring(variable) && ~ischar(variable)
        errorStruct.message =sprintf('The %s input must be either a string or a character type.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
end


% DoesFileExist?
if flags.check_if_doesFileExist
    if 0==exist(variable,'file')
        errorStruct.message =sprintf('The %s input, %s, must be an existing file.',variable_name,variable);
        fcn_INTERNAL_throwError(errorStruct);
    end
end

% DoesDirectoryExist?
if flags.check_if_doesDirectoryExist
    if 0==exist(variable,'dir')
        errorStruct.message =sprintf('The %s input, %s, must be an existing directory.',variable_name,variable);
        fcn_INTERNAL_throwError(errorStruct);
    end
end


% Column length?
if flags.check_required_columns    
    if flags.minNrequiredcolumns==0
        errorStruct.message =sprintf('Need to set minimum number of columns for the %s input.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
    if flags.maxNrequiredcolumns==0
        errorStruct.message =sprintf('Need to set maximum number of columns for the %s input.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
    
    % Exactly a number of columns?
    if flags.minNrequiredcolumns==flags.maxNrequiredcolumns
        if length(variable(1,:))~=flags.minNrequiredcolumns
            errorStruct.message =sprintf('The %s input must have exactly %.0d columns.',variable_name,flags.minNrequiredcolumns);
            fcn_INTERNAL_throwError(errorStruct);
        end
    end
    
    % A minimum number of columns
    if length(variable(1,:))<flags.minNrequiredcolumns
        errorStruct.message =sprintf('The %s input must have at least %.0d columns.',variable_name,flags.minNrequiredcolumns);
        fcn_INTERNAL_throwError(errorStruct);
    end

    % A maximum number of columns
    if length(variable(1,:))>flags.maxNrequiredcolumns
        errorStruct.message =sprintf('The %s input must have no more than %.0d columns.',variable_name,flags.maxNrequiredcolumns);
        fcn_INTERNAL_throwError(errorStruct);
    end
    
end

% Row length?
if flags.check_requiredRowLength    
    required_length = flags.rowLengthRangeRequired;
    if isscalar(required_length(1,:))  % Exact, given number of rows
        if length(variable(:,1))~=required_length
            errorStruct.message =sprintf('The %s input must have exactly %.0d rows',variable_name,required_length);
            fcn_INTERNAL_throwError(errorStruct);
        end
    else
        if required_length(1,2)>required_length(1,1) % Must be at least given number of rows, or more
            min_length = required_length(1,1);
            if length(variable(:,1))<min_length
                errorStruct.message =sprintf('The %s input must have %.0d rows or more',variable_name,min_length);
                fcn_INTERNAL_throwError(errorStruct);
            end
        elseif required_length(1,2)<required_length(1,1) % Must be no more than given number of rows
            max_length = required_length(1,1);
            if length(variable(:,1))>max_length
                errorStruct.message =sprintf('The %s input must have no more than %.0d rows',variable_name,max_length);
                fcn_INTERNAL_throwError(errorStruct);
            end
        else % It has to be equal
            required_length = required_length(1,1);
            if length(variable(:,1))~=required_length
                errorStruct.message =sprintf('The %s input must have %.0d rows or more',variable_name,required_length);
                fcn_INTERNAL_throwError(errorStruct);
            end
        end
    end
end

% Structure?
if flags.check_likeStructure 
    
    % What fields are in the template?
    template_fields = fieldnames(orderfields(flags.structureToBeLike));
        
    % Make sure user's input variable is a structure
    if ~isstruct(variable)
        fprintf(1,'The %s template has fields of:\n',flags.structureToBeLikeName);
        for ith_field = 1:length(template_fields)
            fprintf(1,'\t %s\n',string(template_fields(ith_field)));
        end
        errorStruct.message =sprintf('The %s input must be a structure type. It it not. It should have the same form as the type: %s. See the listing of fields above.',variable_name,flags.structureToBeLikeName);
        fcn_INTERNAL_throwError(errorStruct);
    end
    
    % Make sure all the fields are where they should be
    variable_fields = fieldnames(orderfields(variable));
    if ~isequal(template_fields,intersect(template_fields,variable_fields))
        fprintf(1,'The %s template has fields of:\n',flags.structureToBeLikeName);
        for ith_field = 1:length(template_fields)
            fprintf(1,'\t %s\n',string(template_fields(ith_field)));
        end
        fprintf(1,'The %s input has fields of:\n',variable_name);
        for ith_field = 1:length(variable_fields)
            fprintf(1,'\t %s\n',string(variable_fields(ith_field)));
        end
        errorStruct.message =sprintf('The %s input must be a structure type. All the fields must be match the reference structure.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % Check special structure cases - traversal
    if strcmpi(flags.structureToBeLikeName,'traversal')
        X_central = variable.X;
        Y_central = variable.Y;
        Z_central = variable.Z;
        Station_central = variable.Station;        
        
        % Check that all are numeric
        if  ~isnumeric(X_central) ||  ~isnumeric(Y_central) ||  ~isnumeric(Z_central) ||  ~isnumeric(Station_central)           
            errorStruct.message =sprintf('The %s input must be a traversal type, namely a structure with fields X, Y, Z, and Station, each N x 1 numeric arrays. At least one data field is non-numeric.',variable_name);
            fcn_INTERNAL_throwError(errorStruct);
        end
        
        % Check that all are 1-dimensional columns
        if (length(X_central(1,:))~=1) || (length(Y_central(1,:))~=1) || (length(Z_central(1,:))~=1) ||  (length(Station_central(1,:))~=1)            
            errorStruct.message =sprintf('The %s input must be a traversal type, namely a structure with fields X, Y, Z, and Station, each N x 1 numeric arrays. At least one data field has multiple columns.',variable_name);
            fcn_INTERNAL_throwError(errorStruct);
        end
        
        % Check that their lengths are all the same
        if (length(X_central(:,1))~=length(Y_central(:,1))) || ((length(X_central(:,1))~=length(Z_central(:,1))))  || ((length(X_central(:,1))~=length(Station_central(:,1))))
            warning('The %s input has variables whose lengths do not match. See the workspace for variable information.',variable_name);
            fprintf(1,'\tX length is: %.0d.\n',length(X_central(:,1)));
            fprintf(1,'\tY length is: %.0d.\n',length(Y_central(:,1)));
            fprintf(1,'\tZ length is: %.0d.\n',length(Z_central(:,1)));
            fprintf(1,'\tStation length is: %.0d.\n',length(Station_central(:,1)));
            
            errorStruct.message =sprintf('The %s input must be a traversal type, namely a structure with fields X, Y, Z, and Station, each N x 1 numeric arrays. The lengths do not match.',variable_name);
            fcn_INTERNAL_throwError(errorStruct);
        end
        
        % Make sure the station field is sorted
        if ~issorted(Station_central,'strictascend')
            errorStruct.message =sprintf('The Station field on the %s input must be strictly increasing',variable_name);
            fcn_INTERNAL_throwError(errorStruct);
        end
    end    
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Check special structure cases - traversals
% Convert paths to traversal structures
if strcmpi(flags.structureToBeLikeName,'traversals')
    % Check the all_traversals variables
    try
        test = variable.traversal{1}; % (the file-wide %#ok<*NASGU> covers it)
    catch
        errorStruct.message =sprintf('The variable: %s is expected to be a traversals type, and must a subfield called traversal which is a cell array (e.g. variable.traversal{2}). An array was not found.',variable_name);
        fcn_INTERNAL_throwError(errorStruct);
    end
    
    for i_traversal = 1:length(variable.traversal)
        try
            fcn_DebugTools_checkInputsToFunctions(...
                variable.traversal{i_traversal},'traversal');
        catch ME            
            errorStruct.message =sprintf('The variable: %s is expected to be a traversals type, and must have a subfield called traversal which is a cell array; for eexample: variable.traversal{2}. An error in structure type was found in the %.0d index. The detail is: %s',variable_name,i_traversal,ME.message);
            fcn_INTERNAL_throwError(errorStruct);
        end
    end
end


end % Ends INTERNAL_confirmVariable

%% fcn_INTERNAL_throwError
function fcn_INTERNAL_throwError(errorStruct)
% Throws the error, with a stack that starts at the function that called
% fcn_DebugTools_checkInputsToFunctions. dbstack(3) leaves out three
% levels: this function, INTERNAL_confirmVariable and
% fcn_DebugTools_checkInputsToFunctions itself. (Before 2026-12-08 the
% same stack was read with dbstack(2) inside INTERNAL_confirmVariable, on
% every call.)
errorStruct.stack = dbstack(3);
error(errorStruct);
end % Ends fcn_INTERNAL_throwError

%% fcn_INTERNAL_isGiven
function flagIsGiven = fcn_INTERNAL_isGiven(inputValue)
% True when an optional input was given: anything but the numeric []
% default. An empty structure array (a 'likestructure' template with no
% rows) or empty text counts as given, as it did in the positional form
% before 2026-12-08.
flagIsGiven = ~(isnumeric(inputValue) && isempty(inputValue));
end % Ends fcn_INTERNAL_isGiven

function fcn_INTERNAL_warnUnknownTypePart(variableTypeString)
% Warns when part of the type text is read by no rule of this function
% (W045). A misspelled part is otherwise silently ignored: for example
% '1columns_of_numbers' (an extra "s") checks no column count, and
% 'nonzero_' checks nothing. The same inputs still pass and fail; this
% only says so. Each type text is examined once per MATLAB session (kept
% in a persistent list), so a check in a loop warns once and stays fast.
persistent typeTextsSeen
if isempty(typeTextsSeen)
    typeTextsSeen = {};
end
if any(strcmp(variableTypeString, typeTextsSeen))
    return
end
typeTextsSeen{end+1} = variableTypeString;

% Whole-text types first, then take away every part a rule reads (in the
% same way INTERNAL_fcn_setFlagsByType reads them); what is left is unknown
exactTypes = {'station','stations','path','path2or3D','elevated_path','paths', ...
    'likestructure','traversal','traversals','polytopes','mixedset'};
if any(strcmpi(variableTypeString, exactTypes))
    return
end
unknownPart = regexprep(variableTypeString, '(strictlypositive_|positive_|squarematrix_)', '');
unknownPart = regexprep(unknownPart, '(_of_char_strings|_of_numbers|_of_integers|_of_mixed|_of_chars|_of_strings)', '');
unknownPart = regexprep(unknownPart, '(\dor\dcolumn|\dorMorecolumn|\dcolumn)', '');
unknownPart = regexprep(unknownPart, '(DoesFileExist|DoesDirectoryExist)', '');
if ~isempty(unknownPart)
    warning('DebugTools:checkInputsToFunctions:unknownTypePart', ...
        ['The type text ''%s'' has a part that fcn_DebugTools_checkInputsToFunctions does not read: ''%s''. ' ...
        'That part is ignored, so what it names is not checked (for example, ''1columns_of_numbers'' checks no column count: ' ...
        'use ''1column_of_numbers''). To list the types: fcn_DebugTools_checkInputsToFunctions([], '''').'], ...
        variableTypeString, unknownPart);
end
end % Ends fcn_INTERNAL_warnUnknownTypePart

function allowable_inputs = INTERNAL_fcn_showPossibleFields
num_inputs = 0;

% General cases
num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'Mcolumn_of...';
allowable_inputs(num_inputs).description = 'checks that the input type is K x M of ...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'NorMcolumn...';
allowable_inputs(num_inputs).description = 'checks that the input type is of minimum K x N to maximum K x M of ...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'NorMorecolumn...';
allowable_inputs(num_inputs).description = 'checks that the input type is of minimum K x N or maximum K x inf of ...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'positive_...';
allowable_inputs(num_inputs).description = 'checks that the input type is positive ...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'strictlypositive_...';
allowable_inputs(num_inputs).description = 'checks that the input type is strictlypositive ...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'squarematrix_...';
allowable_inputs(num_inputs).description = 'checks that the input has the same number of rows and columns ...';


num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_numbers...';
allowable_inputs(num_inputs).description = 'checks that the input type is numeric (uses isnumeric). With a column count (e.g. 1column_of_numbers) it also REFUSES NaN: use _of_mixed where NaN is expected...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_integers...';
allowable_inputs(num_inputs).description = 'checks that the input type is of_integers...';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_mixed...';
allowable_inputs(num_inputs).description = 'checks that the input type is numeric but can include NaN (gaps, separators, ''no value'' cells), e.g. 1column_of_mixed. Every other column type refuses NaN..';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_chars...';
allowable_inputs(num_inputs).description = 'checks that the input type is a char type (uses ischar)';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_strings...';
allowable_inputs(num_inputs).description = 'checks that the input type is a string type (uses isstring)';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '_of_char_strings...';
allowable_inputs(num_inputs).description = 'checks that the input type is either a char or a string type (uses isstring and ischar)';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'DoesFileExist...';
allowable_inputs(num_inputs).description = 'checks that the input type is an existing file';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'DoesDirectoryExist...';
allowable_inputs(num_inputs).description = 'checks that the input type is an existing directory';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'likestructure...';
allowable_inputs(num_inputs).description = 'checks that the input structure has same fields as a template structure, even if out of order';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'polytopes...';
allowable_inputs(num_inputs).description = 'checks that the input type is a polytope type, e.g. a structure with fields: vertices, xv, yv, distances, mean, area, max_radius.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'mixedset...';
allowable_inputs(num_inputs).description = 'checks that the input type is a structure matching a given template..';

% Specific cases follow
num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '1column_of_numbers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 1. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'positive_1column_of_numbers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 1 and is a strictly positive number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '2column_of_numbers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 2 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '4column_of_numbers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 4 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '2or3column_of_numbers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 2 or N x 3 and is a number. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = '2column_of_integers';
allowable_inputs(num_inputs).description = 'checks that the input type is N x 2 and is an integer. Optional input: an integer forcing the value of N, giving an error if the input variable does not have length N. Another optional input is a rwo vector [A B] where, if B is greater than A, then the vector must be A or longer. If B is less than A, then the vector must be A or shorter. If B = A, then the vector must be length A, and no shorter or greater.';

% Path library types
num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'station';
allowable_inputs(num_inputs).description = 'Path library type: checks that the station type is N x 1 and is a number.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'stations';
allowable_inputs(num_inputs).description = 'Path library type: checks that the station type is N x 1 and is a number, with N >= 2.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'path';
allowable_inputs(num_inputs).description = 'Path library type: checks that the path type is N x 2 with N>=2';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'path2or3D';
allowable_inputs(num_inputs).description = 'Path library type: checks that the path type is N x 2 or N x 3, with N>=2';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'elevated_path';
allowable_inputs(num_inputs).description = 'Path library type: checks that the elevated path type is N x 3 with N>=2';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'paths';
allowable_inputs(num_inputs).description = 'Path library type: checks that the path type is N x 2 with N>=3';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'traversal (DEPRECATED)';
allowable_inputs(num_inputs).description = 'Path library type: checks if a structure with X, Y, and Station, and that each has an N x 1 vector within all of same length. Further, the Station field must be strictly increasing.';

num_inputs = num_inputs+1;
allowable_inputs(num_inputs).name = 'traversals (DEPRECATED)';
allowable_inputs(num_inputs).description = 'Path library type: checks if a structure containing a subfield that is a cell array of traveral{i}, e.g. "data.traversal{3}", with each traversal also meeting traversal requirements.';

end



