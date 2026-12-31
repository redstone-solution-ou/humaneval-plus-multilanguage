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

    if ischar(strings)
        strings = split_characters(strings);
    end
    strings = reshape(strings, 1, []);

    keep = false(1, numel(strings));
    for k = 1:numel(strings)
        % strncmp does not accept a length of 0 in Octave.
        keep(k) = isempty(prefix) || strncmp(strings{k}, prefix, numel(prefix));
    end
    result = strings(keep);
end

function chars = split_characters(text)
%SPLIT_CHARACTERS Split UTF-8 text into a row cell array of its code points.
    % The continuation bytes of UTF-8 have the form 10xxxxxx.
    starts = find(bitand(double(text), 192) ~= 128);
    stops = [starts(2:end) - 1, numel(text)];
    chars = cell(1, numel(starts));
    for k = 1:numel(starts)
        chars{k} = text(starts(k):stops(k));
    end
end
