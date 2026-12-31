function check(c, n, expected)
    result = is_equal_to_sum_even(n);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && result == expected)
        error('case %d: is_equal_to_sum_even(%d) returned %s, expected %s', ...
            c, n, show(result), show(expected));
    end
end

function s = show(value)
    if islogical(value) && isscalar(value)
        if value
            s = 'true';
        else
            s = 'false';
        end
    elseif isnumeric(value) || islogical(value) || ischar(value)
        s = sprintf('%s %s', class(value), mat2str(value(:).'));
    else
        s = sprintf('a value of class %s', class(value));
    end
end
