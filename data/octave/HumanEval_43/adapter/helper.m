function check(c, v, expected)
    result = pairs_sum_to_zero(v);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = ['a value of class ', class(x)];
    end
end
