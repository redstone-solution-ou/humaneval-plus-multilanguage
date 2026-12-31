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
    if isempty(s)
        words = cell(1, 0);
        return;
    end
    s = replace_unicode_spaces(s);
    codes = double(s);
    is_sep = codes == double(',') | codes == 32 ...
        | (codes >= 9 & codes <= 13) | (codes >= 28 & codes <= 31);
    edges = diff(double([true, is_sep, true]));
    first = find(edges == -1);
    last = find(edges == 1) - 1;
    words = cell(1, numel(first));
    for k = 1:numel(first)
        words{k} = s(first(k):last(k));
    end
end

function s = replace_unicode_spaces(s)
% Replace each non-ASCII whitespace character (UTF-8 bytes) with a space.
    spaces = {[194 133], [194 160], [225 154 128], [226 128 168], ...
        [226 128 169], [226 128 175], [226 129 159], [227 128 128]};
    for b = 128:138
        spaces{end + 1} = [226 128 b];
    end
    for k = 1:numel(spaces)
        s = strrep(s, char(spaces{k}), ' ');
    end
end
