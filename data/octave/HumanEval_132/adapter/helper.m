function check(c, str, expected)
    result = is_nested(str);
    if ~((islogical(result) || isnumeric(result)) && isequal(result, expected))
        error('case %d: is_nested returned %s, expected %s', ...
            c, value_text(result), value_text(expected));
    end
end

function text = value_text(value)
    if (islogical(value) || isnumeric(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
