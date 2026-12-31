function check(c, a, b, expected)
    result = cycpattern_check(a, b);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (islogical(v) || isnumeric(v)) && ndims(v) == 2
        s = mat2str(v);
    elseif ischar(v) && size(v, 1) <= 1
        s = ['''', v, ''''];
    else
        s = ['a value of class ', class(v)];
    end
end
