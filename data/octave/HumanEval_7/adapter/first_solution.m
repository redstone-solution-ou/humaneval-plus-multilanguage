function filtered = filter_by_substring(strings, substring)
%FILTER_BY_SUBSTRING Keep only the strings that contain a given substring.
%   filtered = FILTER_BY_SUBSTRING(strings, substring) takes a row cell array
%   of char vectors and returns a row cell array with only those that contain
%   the char vector substring, in their original order. Every string contains
%   the empty substring.
%
%   Examples:
%       filter_by_substring({}, 'a')
%       % returns an empty cell array
%
%       filter_by_substring({'abc', 'bacd', 'cde', 'array'}, 'a')
%       % returns {'abc', 'bacd', 'array'}

    if isempty(substring)
        % strfind never matches an empty pattern
        filtered = strings;
        return;
    end

    keep = false(size(strings));
    for k = 1:numel(strings)
        keep(k) = ~isempty(strfind(strings{k}, substring));
    end
    filtered = strings(keep);
end
