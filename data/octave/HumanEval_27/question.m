function flipped = flip_case(str)
%FLIP_CASE Swap the case of every letter of a string.
%   FLIPPED = FLIP_CASE(STR) returns the char row vector STR with its
%   lowercase characters converted to uppercase and its uppercase
%   characters converted to lowercase. Other characters are unchanged.
%
%   STR and FLIPPED hold UTF-8 text: each element of the char array is one
%   byte. A character of the problem is a Unicode code point, not a byte or
%   a UTF-16 unit, so a non-ASCII character spans several elements.
%   The full Unicode case mappings apply to non-ASCII letters: one character
%   can become several (U+00DF, sharp s, becomes 'SS'), a capital sigma at
%   the end of a word becomes the final small sigma (U+03C2), and titlecase
%   characters (such as U+01C5) are unchanged.
%
%   Example:
%       flip_case('Hello')
%       % returns 'hELLO'

    error('not implemented');
end
