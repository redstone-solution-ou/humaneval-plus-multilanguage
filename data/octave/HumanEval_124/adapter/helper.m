function check(c, date, expected)
    result = valid_date(date);
    if ~isequal(result, expected)
        error('case %d: valid_date returned %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (islogical(value) || isnumeric(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
