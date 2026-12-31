function check(c, text, expected)
    result = is_palindrome(text);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        s = mat2str(value);
    else
        s = ['a value of class ', class(value)];
    end
end
