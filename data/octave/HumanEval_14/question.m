function prefixes = all_prefixes(str)
%ALL_PREFIXES All prefixes of a string, from shortest to longest.
%   PREFIXES = ALL_PREFIXES(STR) returns a 1-by-N cell array of character
%   row vectors that holds all the non-empty prefixes of the character
%   vector STR, from shortest to longest. N is the number of characters
%   of STR. If STR is empty, PREFIXES is an empty cell array.
%
%   STR may have non-ASCII text. It is a char array that holds the UTF-8
%   bytes of the text, and a character is a Unicode code point, not a byte
%   or a UTF-16 unit: a prefix never ends inside a multibyte character.
%
%   Example:
%       all_prefixes('abc')
%       % returns {'a', 'ab', 'abc'}

    error('not implemented');
end
