function check(c, str, substring, expected)
    result = how_many_times(str, substring);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || ischar(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
