function check(c, arr, expected)
    result = smallest_change(arr);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        error('case %d: smallest_change(%s) returned %s, expected %s', ...
            c, mat2str(arr), show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s', class(v));
    end
end
