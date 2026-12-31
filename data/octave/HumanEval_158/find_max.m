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
    word = '';
    if isempty(words)
        return;
    end
    % The byte order of UTF-8 is the order of the code points.
    sorted_words = sort(words);
    best = -1;
    for k = 1:numel(sorted_words)
        n = count_unique_chars(sorted_words{k});
        if n > best
            best = n;
            word = sorted_words{k};
        end
    end
end

function n = count_unique_chars(text)
% Number of distinct code points in a UTF-8 char row vector.
    if isempty(text)
        n = 0;
        return;
    end
    bytes = double(text);
    % Each byte that is not a continuation byte starts a character.
    starts = find(bytes < 128 | bytes >= 192);
    stops = [starts(2:end) - 1, numel(bytes)];
    chars = cell(1, numel(starts));
    for k = 1:numel(starts)
        chars{k} = text(starts(k):stops(k));
    end
    n = numel(unique(chars));
end
