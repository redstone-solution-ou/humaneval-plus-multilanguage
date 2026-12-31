function count = count_distinct_characters(str)
%COUNT_DISTINCT_CHARACTERS Number of distinct characters, ignoring case.
%   COUNT = COUNT_DISTINCT_CHARACTERS(STR) returns how many distinct
%   characters (regardless of case) the char row vector STR consists of.
%   An empty STR has 0 characters.
%
%   STR can hold non-ASCII text, encoded as UTF-8. A character is a Unicode
%   code point, not a byte or a UTF-16 unit. Case is ignored by converting
%   the text to lowercase with the Unicode rules, for non-ASCII letters too,
%   and counting the distinct code points of the lowercase text.
%
%   Examples:
%       count_distinct_characters('xyzXYZ')   % returns 3
%       count_distinct_characters('Jerry')    % returns 4

    error('not implemented');
end
