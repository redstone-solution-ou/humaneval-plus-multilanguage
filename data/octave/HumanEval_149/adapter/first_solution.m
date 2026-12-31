function result = sorted_list_sum(lst)
%SORTED_LIST_SUM Keep the strings of even length and sort them.
%   RESULT = SORTED_LIST_SUM(LST) takes a row cell array of character
%   vectors LST, deletes the strings that have an odd length, and returns
%   the remaining strings as a sorted row cell array.
%
%   LST is always a cell array of character vectors, never a numeric array,
%   and it may contain duplicates, which are kept.
%
%   The strings are in ascending order of length. Strings of the same length
%   are in alphabetical order (by character code, so 'B' is before 'a').
%   If no string remains, RESULT is an empty cell array, cell(1, 0).
%
%   The strings are encoded in UTF-8, and the length of a string is its
%   number of characters (code points), not its number of bytes.
%
%   Examples:
%       sorted_list_sum({'aa', 'a', 'aaa'})        % returns {'aa'}
%       sorted_list_sum({'ab', 'a', 'aaa', 'cd'})  % returns {'ab', 'cd'}

    result = cell(1, 0);
    if isempty(lst)
        return;
    end

    lens = cellfun(@count_chars, lst);
    keep = mod(lens, 2) == 0;
    if ~any(keep)
        return;
    end
    words = lst(keep);
    lens = lens(keep);

    % Sort alphabetically, then by length: sort is stable, so the strings of
    % the same length stay in alphabetical order.
    [~, alpha] = sort(words);
    words = words(alpha);
    [~, order] = sort(lens(alpha));
    result = words(order);
end

function n = count_chars(s)
% Number of code points of a UTF-8 string: skip the continuation bytes.
    n = nnz(bitand(double(s), 192) ~= 128);
end
