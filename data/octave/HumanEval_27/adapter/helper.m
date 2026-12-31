function check(c, str, expected)
    result = flip_case(str);
    if ~ischar(result)
        error('case %d: got a value of class %s, expected ''%s''', ...
            c, class(result), expected);
    end
    same = isequal(result, expected) || (isempty(result) && isempty(expected));
    if ~same
        error('case %d: got ''%s'', expected ''%s''', c, result, expected);
    end
end
