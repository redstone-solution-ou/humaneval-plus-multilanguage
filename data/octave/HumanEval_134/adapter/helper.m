function check(c, txt, expected)
    result = check_if_last_char_is_a_letter(txt);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(value)
    if (islogical(value) || isnumeric(value) || ischar(value)) && ndims(value) == 2
        s = mat2str(value);
    else
        s = sprintf('a value of class %s', class(value));
    end
end
