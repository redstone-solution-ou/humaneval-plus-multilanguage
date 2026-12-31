function check(c, lst, expected_a, expected_b)
    [a, b] = largest_smallest_integers(lst);
    if ~same_value(a, expected_a) || ~same_value(b, expected_b)
        error('case %d: got a = %s, b = %s, expected a = %s, b = %s', c, ...
            show_value(a), show_value(b), ...
            show_value(expected_a), show_value(expected_b));
    end
end

function ok = same_value(result, expected)
    if ~isnumeric(result)
        ok = false;
    elseif isempty(expected)
        ok = isempty(result);
    else
        ok = isequal(result, expected);
    end
end

function s = show_value(x)
    if isnumeric(x) && isempty(x)
        s = '[]';
    elseif (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x, 17);
    else
        s = sprintf('a value of class %s', class(x));
    end
end
