function check(c, arr, k, expected)
    result = add_elements(arr, k);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value)
    if (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
