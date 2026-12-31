function check(c, numbers, expected)
    [s, p] = sum_product(numbers);
    if ~(isequal(s, expected(1)) && isequal(p, expected(2)))
        error('case %d: got s = %s, p = %s, expected s = %s, p = %s', c, ...
            show_value(s), show_value(p), ...
            show_value(expected(1)), show_value(expected(2)));
    end
end

function text = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        text = mat2str(x, 17);
    else
        text = sprintf('<value of class %s>', class(x));
    end
end
