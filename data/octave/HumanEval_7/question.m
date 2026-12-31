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

    error('not implemented');
end
