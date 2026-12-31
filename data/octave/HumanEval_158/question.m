function word = find_max(words)
%FIND_MAX Word with the maximum number of unique characters.
%   WORD = FIND_MAX(WORDS) accepts a cell array of char row vectors, WORDS,
%   that contains different words. It returns the word with the maximum
%   number of unique characters, as a char row vector. If multiple words
%   have the maximum number of unique characters, it returns the one that
%   comes first in lexicographical order.
%
%   The words are encoded in UTF-8: a character is a Unicode code point,
%   which can take more than one element of the char array.
%
%   Examples:
%       find_max({'name', 'of', 'string'})    % returns 'string'
%       find_max({'name', 'enam', 'game'})    % returns 'enam'
%       find_max({'aaaaaaa', 'bb', 'cc'})     % returns 'aaaaaaa'
    error('not implemented');
end
