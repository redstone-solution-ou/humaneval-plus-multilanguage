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

    error('not implemented');
end
