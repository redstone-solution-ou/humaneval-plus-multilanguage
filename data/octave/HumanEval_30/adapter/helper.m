function check(c, numbers, expected)
    result = get_positive(numbers);
    ok = isnumeric(result);
    if ok
        if isempty(expected)
            ok = isempty(result);
        else
            ok = isequal(size(result), size(expected));
            if ok
                r = double(result);
                close_enough = abs(r - expected) <= 1e-06 + 1e-7 * abs(expected);
                ok = all(r == expected | close_enough);
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
