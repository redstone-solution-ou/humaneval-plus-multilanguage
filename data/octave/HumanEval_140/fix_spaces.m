function result = fix_spaces(text)
%FIX_SPACES Replace the spaces of a string with underscores or dashes.
%   RESULT = FIX_SPACES(TEXT) takes a char row vector TEXT, replaces all
%   spaces in it with underscores, and if the string has more than 2
%   consecutive spaces, replaces all those consecutive spaces with a
%   single '-'.
%
%   RESULT is a char row vector (an empty char array when TEXT is empty).
%
%   TEXT may hold non-ASCII text. A character of the problem is a Unicode
%   code point, not a byte or a UTF-16 unit. The char array holds the UTF-8
%   bytes of the text, so one character can take several elements of TEXT.
%   All characters other than the space ' ' must be kept unchanged.
%
%   Examples:
%     fix_spaces('Example')       % returns 'Example'
%     fix_spaces('Example 1')     % returns 'Example_1'
%     fix_spaces(' Example 2')    % returns '_Example_2'
%     fix_spaces(' Example   3')  % returns '_Example-3'

    % The space is a single byte in UTF-8 and never part of another
    % character, so replacing it leaves the other characters intact.
    result = regexprep(text, ' {3,}', '-');
    result = strrep(result, ' ', '_');
end
