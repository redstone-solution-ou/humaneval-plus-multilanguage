function result = filter_by_prefix(strings, prefix)
%FILTER_BY_PREFIX Keep only the strings that start with a given prefix.
%   RESULT = FILTER_BY_PREFIX(STRINGS, PREFIX) returns a row cell array with
%   the elements of STRINGS that start with the char row PREFIX, in their
%   original order. RESULT is an empty cell array when no element matches.
%   Every string starts with the empty prefix ''.
%
%   STRINGS is a cell array of char rows. It can also be a single char row,
%   which stands for the sequence of its characters: each character is then
%   one string of the input.
%
%   Text can be non-ASCII. A char array holds the UTF-8 bytes of the text, and
%   a character is a Unicode code point, not a byte: it can take 1 to 4
%   elements of the char array.
%
%   Examples:
%      filter_by_prefix({}, 'a')
%      % returns {} (empty cell array)
%
%      filter_by_prefix({'abc', 'bcd', 'cde', 'array'}, 'a')
%      % returns {'abc', 'array'}
%
%      filter_by_prefix('abca', 'a')
%      % returns {'a', 'a'}

    error('not implemented');
end
