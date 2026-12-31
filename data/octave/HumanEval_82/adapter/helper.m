function check(c, str, expected)
    result = prime_length(str);
    if ~((islogical(result) || isnumeric(result)) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (islogical(value) || isnumeric(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
