function words = words_string(s)
%WORDS_STRING Split a string into words.
%   words = WORDS_STRING(s) takes a char row vector s that holds words
%   separated by commas or spaces. It splits s into words and returns them,
%   in order, as a row cell array of char row vectors. Consecutive
%   separators count as one, so no word is empty. Any other whitespace
%   character (tab, newline, Unicode space, ...) separates words like a
%   space does. If s contains no words, the result is an empty cell array.
%   s holds the UTF-8 bytes of the text.
%
%   For example:
%   words_string('Hi, my name is John')
%       returns {'Hi', 'my', 'name', 'is', 'John'}
%   words_string('One, two, three, four, five, six')
%       returns {'One', 'two', 'three', 'four', 'five', 'six'}
    error('not implemented');
end
