% script_test_fcn_DebugTools_cprintf.m
% This is a script to exercise the function: fcn_DebugTools_cprintf.m
% This function was written on 2023_01_29 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2023_01_29:
% - first write of the code (this is just a wrapper for cprint)
%
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Formatted revision lists to Markdown format
%
% 2026_01_19 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_DebugTools_cprintf
%   % * Made bold and underlined formats more clear in the examples
%
% 2026_12_04 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_DebugTools_cprintf
%   % * Added TEST cases 20001-20004 with asserts, guarding B004 (values
%   %   after the format were dropped) and the count output

% TO-DO:
% 2025_11_20 by Sean Brennan, sbrennan@psu.edu
% - Need to put into standard form

close all;



%% Built-in test cases
fcn_DebugTools_cprintf('text',    'regular black text ');
fcn_DebugTools_cprintf('hyper',   'followed %s','by ');
fcn_DebugTools_cprintf('key',     '%d colored ',5);
fcn_DebugTools_cprintf('-comment','& underlined ');
fcn_DebugTools_cprintf('err',     'elements:\n');
fcn_DebugTools_cprintf('cyan',    'cyan ');
fcn_DebugTools_cprintf('_green',  'underlined green ');
fcn_DebugTools_cprintf(-[1,0,1],  'underlined magenta ');
fcn_DebugTools_cprintf([1,0.5,0], 'and multi-\nline orange\n');
fcn_DebugTools_cprintf('*blue',   'and *bold* (R2011b+ only)\n');

%% Comprehensive list
fprintf(1,'\n');
fprintf(1,'Comprehensive list of fcn_DebugTools_cprintf options:\n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined STYLE names. NOTE: the STYLE entries are not case sensitive:\n');
fcn_DebugTools_cprintf('Text',                   '\t ''Text'' - default: black \n');
fcn_DebugTools_cprintf('Keywords',               '\t ''Keywords'' - default: blue \n');
fcn_DebugTools_cprintf('Comments',               '\t ''Comments'' - default: green \n');
fcn_DebugTools_cprintf('Strings',                '\t ''Strings'' - default: purple \n');
fcn_DebugTools_cprintf('UnterminatedStrings',    '\t ''UnterminatedStrings'' - default: dark red \n');
fcn_DebugTools_cprintf('SystemCommands',         '\t ''SystemCommands'' - default: orange \n');
fcn_DebugTools_cprintf('Errors',                 '\t ''Errors'' - default: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',             '\t ''Hyperlinks'' - default: underlined blue \n');
fprintf(1,'\n');
fprintf(1,'Possible pre-defined COLOR names. NOTE: the COLOR entries are not case sensitive:\n')
fcn_DebugTools_cprintf('Black',                  '\t ''Black'' - default: black \n');
fcn_DebugTools_cprintf('Cyan',                   '\t ''Cyan'' - default: cyan \n');
fcn_DebugTools_cprintf('Magenta',                '\t ''Magenta'' - default: magenta \n');
fcn_DebugTools_cprintf('Blue',                   '\t ''Blue'' - default: blue \n');
fcn_DebugTools_cprintf('Green',                  '\t ''Green'' - default: green \n');
fcn_DebugTools_cprintf('Red',                    '\t ''Red'' - default: red \n');
fcn_DebugTools_cprintf('Yellow',                 '\t ''Yellow'' - default: yellow \n');
fcn_DebugTools_cprintf('White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - default: white \n');
fprintf(1,'\n');
fprintf(1,'Possible UNDERLINED (-) or (_) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('-Text',                   '\t ''Text'' - underlined: black \n');
fcn_DebugTools_cprintf('-Keywords',               '\t ''Keywords'' - underlined: blue \n');
fcn_DebugTools_cprintf('-Comments',               '\t ''Comments'' - underlined: green \n');
fcn_DebugTools_cprintf('-Strings',                '\t ''Strings'' - underlined: purple \n');
fcn_DebugTools_cprintf('-UnterminatedStrings',    '\t ''UnterminatedStrings'' - underlined: dark red \n');
fcn_DebugTools_cprintf('-SystemCommands',         '\t ''SystemCommands'' - underlined: orange \n');
fcn_DebugTools_cprintf('-Errors',                 '\t ''Errors'' - underlined: light red \n');
fcn_DebugTools_cprintf('-Hyperlinks',             '\t ''Hyperlinks'' - underlined: underlined blue \n');
fcn_DebugTools_cprintf('-Black',                  '\t ''Black'' - underlined: black \n');
fcn_DebugTools_cprintf('-Cyan',                   '\t ''Cyan'' - underlined: cyan \n');
fcn_DebugTools_cprintf('-Magenta',                '\t ''Magenta'' - underlined: magenta \n');
fcn_DebugTools_cprintf('-Blue',                   '\t ''Blue'' - underlined: blue \n');
fcn_DebugTools_cprintf('-Green',                  '\t ''Green'' - underlined: green \n');
fcn_DebugTools_cprintf('-Red',                    '\t ''Red'' - underlined: red \n');
fcn_DebugTools_cprintf('-Yellow',                 '\t ''Yellow'' - underlined: yellow \n');
fcn_DebugTools_cprintf('-White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - underlined: white \n');
fprintf(1,'\n');
fprintf(1,'Possible BOLD (*) names. NOTE: not case sensitive:\n')
fcn_DebugTools_cprintf('*Text',                   '\t ''Text'' - bold: black \n');
fcn_DebugTools_cprintf('*Keywords',               '\t ''Keywords'' - bold: blue \n');
fcn_DebugTools_cprintf('*Comments',               '\t ''Comments'' - bold: green \n');
fcn_DebugTools_cprintf('*Strings',                '\t ''Strings'' - bold: purple \n');
fcn_DebugTools_cprintf('*UnterminatedStrings',    '\t ''UnterminatedStrings'' - bold: dark red \n');
fcn_DebugTools_cprintf('*SystemCommands',         '\t ''SystemCommands'' - bold: orange \n');
fcn_DebugTools_cprintf('*Errors',                 '\t ''Errors'' - bold: light red \n');
fcn_DebugTools_cprintf('Hyperlinks',              '\t ''Hyperlinks'' - DOES NOT WORK!\n')
fcn_DebugTools_cprintf('*Black',                  '\t ''Black'' - bold: black \n');
fcn_DebugTools_cprintf('*Cyan',                   '\t ''Cyan'' - bold: cyan \n');
fcn_DebugTools_cprintf('*Magenta',                '\t ''Magenta'' - bold: magenta \n');
fcn_DebugTools_cprintf('*Blue',                   '\t ''Blue'' - bold: blue \n');
fcn_DebugTools_cprintf('*Green',                  '\t ''Green'' - bold: green \n');
fcn_DebugTools_cprintf('*Red',                    '\t ''Red'' - bold: red \n');
fcn_DebugTools_cprintf('*Yellow',                 '\t ''Yellow'' - bold: yellow \n');
fcn_DebugTools_cprintf('*White',                  '\t ''White'''); fcn_DebugTools_cprintf('Black',' - bold: white \n');
fprintf(1,'\n');
fprintf(1,'Color range listing examples: G are rows, B are columns\n')
for ith_R = 0:0.25:1
    fcn_DebugTools_cprintf([ith_R,0,0],sprintf('RGB setting: [%.1f G B]\n',ith_R));
    for ith_G = 0:0.25:1
        for ith_B = 0:0.25:1
            fcn_DebugTools_cprintf([ith_R,ith_G,ith_B],sprintf('[%.1f %.1f %.1f]',ith_R, ith_G, ith_B));
        end
        fprintf(1,'\n');
    end
    fprintf(1,'\n');
end


%% TEST cases: the values after the format are printed (B004)
% In the Command Window cprintf colors text through the desktop, and evalc
% may not capture it; without a desktop (matlab -batch) cprintf falls back
% to plain fprintf, which evalc captures. So the printed text is checked
% only without a desktop. The 'Keywords' style is used because cprintf
% sends red styles to the error stream, which evalc never captures.
flag_canCaptureText = ~usejava('desktop');

% TEST 20001: one number fills %d
printedText = evalc('fcn_DebugTools_cprintf(''Keywords'',''%d colored\n'',4)');
if flag_canCaptureText
    assert(contains(printedText,'4 colored'));
    assert(~contains(printedText,'%d'));
end

% TEST 20002: a string fills %s (as in the release scripts of other repos)
printedText = evalc('fcn_DebugTools_cprintf(''Keywords'',''Checking folder: %s\n'',''C:\Temp'')');
if flag_canCaptureText
    assert(contains(printedText,'Checking folder: C:\Temp'));
end

% TEST 20003: several values, including a last value of -1 (printed, not
% taken as a "fast mode" flag)
printedText = evalc('fcn_DebugTools_cprintf(''Keywords'',''%d of %d, then %d\n'',3,7,-1)');
if flag_canCaptureText
    assert(contains(printedText,'3 of 7, then -1'));
end

% TEST 20004: the count output is returned when asked for
countPrinted = 0;
evalc('countPrinted = fcn_DebugTools_cprintf(''Keywords'',''abc\n'');');
assert(isnumeric(countPrinted) && isscalar(countPrinted));

%% Fail conditions
if 1==0
    %% Bad input
    output_string = fcn_DebugTools_addStringToEnd(input_string,value_to_add);
end
    