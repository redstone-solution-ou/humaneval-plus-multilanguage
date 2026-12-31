function count = how_many_times(str, substring)
%HOW_MANY_TIMES Count the occurrences of a substring, overlaps included.
%   COUNT = HOW_MANY_TIMES(STR, SUBSTRING) returns how many times the char
%   row vector SUBSTRING can be found in the char row vector STR.
%   Overlapping occurrences are counted. An empty SUBSTRING is found once
%   before each character of STR and once at its end.
%
%   The char vectors hold UTF-8 bytes, so a non-ASCII character takes
%   several elements but is a single character.
%
%   Examples:
%       how_many_times('', 'a')
%       % returns 0
%
%       how_many_times('aaa', 'a')
%       % returns 3
%
%       how_many_times('aaaa', 'aa')
%       % returns 3

    error('not implemented');
end
