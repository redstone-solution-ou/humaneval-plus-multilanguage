function check(c, x, y, expected)
    result = add(x, y);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: add(%s, %s) returned %s, expected %s', c, ...
            show_value(x), show_value(y), show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
