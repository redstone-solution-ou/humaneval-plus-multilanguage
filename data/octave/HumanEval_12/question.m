function result = longest(strings)
%LONGEST Return the longest string of a cell array of strings.
%   RESULT = LONGEST(STRINGS) returns the longest of the char row vectors in
%   the cell array STRINGS. If several strings have the same greatest length,
%   RESULT is the first one of them. If STRINGS is empty, RESULT is the empty
%   numeric array [] (not the empty string '').
%
%   The strings can hold non-ASCII text, stored as UTF-8 bytes in the char
%   arrays. The length of a string is its number of Unicode code points, not
%   its number of bytes or of UTF-16 units.
%
%   Examples:
%      longest({})
%      % returns []
%
%      longest({'a', 'b', 'c'})
%      % returns 'a'
%
%      longest({'a', 'bb', 'ccc'})
%      % returns 'ccc'

    error('not implemented');
end
