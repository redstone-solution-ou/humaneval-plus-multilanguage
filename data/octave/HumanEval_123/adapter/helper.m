function check(c, n, expected)
    result = get_odd_collatz(n);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s and size %s', class(v), mat2str(size(v)));
    end
end
