function check(c, s0, s1, expected)
    result = same_chars(s0, s1);
    ok = (islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected);
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if islogical(value) && isscalar(value)
        if value
            text = 'true';
        else
            text = 'false';
        end
    elseif (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
