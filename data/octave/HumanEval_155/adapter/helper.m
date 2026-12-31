function check(c, num, expected)
    result = even_odd_count(num);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
