function check(c, n, expected)
    result = string_sequence(n);
    if ~ischar(result)
        error('case %d: expected a char row vector ''%s'', got a value of class %s', ...
            c, expected, class(result));
    end
    same = isequal(size(result), size(expected)) && all(result == expected);
    if ~same && ~(isempty(result) && isempty(expected))
        error('case %d: got ''%s'' (size %s), expected ''%s''', ...
            c, result(:).', mat2str(size(result)), expected);
    end
end
