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

    if isempty(substring)
        count = count_characters(str) + 1;
    elseif numel(substring) > numel(str)
        count = 0;
    else
        % strfind reports overlapping matches.
        count = numel(strfind(str, substring));
    end
end

function n = count_characters(str)
%COUNT_CHARACTERS Number of code points in a char vector of UTF-8 bytes.
    bytes = double(str);
    % Continuation bytes are in the range 128 to 191.
    n = nnz(bytes < 128 | bytes >= 192);
end
