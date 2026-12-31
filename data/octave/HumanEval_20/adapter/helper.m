function check(c, numbers, expected)
    result = find_closest_elements(numbers);
    ok = isnumeric(result) && isequal(size(result), size(expected));
    if ok
        delta = abs(double(result) - expected);
        ok = all(delta <= 1e-06 + 1e-7 * abs(expected));
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
