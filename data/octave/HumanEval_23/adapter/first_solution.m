function n = strlen(str)
%STRLEN Return the length of the given string.
%   N = STRLEN(STR) returns the number of characters in the char row STR.
%
%   STR holds the UTF-8 bytes of the text. A character is a Unicode code
%   point, not a byte or a UTF-16 unit, so a non-ASCII character that takes
%   several bytes (several elements of STR) counts as one character.
%   STR can be empty. N is a double.
%
%   Examples:
%     strlen('')                 % returns 0
%     strlen('abc')              % returns 3
%     strlen(char([195 169]))    % returns 1 (the two UTF-8 bytes of U+00E9)

    % Each code point has exactly one byte that is not a UTF-8
    % continuation byte (128 to 191).
    bytes = double(str(:));
    n = nnz(bytes < 128 | bytes >= 192);
end
