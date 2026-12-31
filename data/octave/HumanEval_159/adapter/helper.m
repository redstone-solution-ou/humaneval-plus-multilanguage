function check(c, number, need, remaining, expected)
    result = eat(number, need, remaining);
    if ~(isnumeric(result) && isequal(size(result), size(expected)) && isequal(result, expected))
        error('case %d: eat(%d, %d, %d) returned %s, expected %s', ...
            c, number, need, remaining, show(result), mat2str(expected));
    end
end

function text = show(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
