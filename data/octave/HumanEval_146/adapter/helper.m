function check(c, nums, expected)
    result = specialFilter(nums);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        error('case %d: specialFilter(%s) returned %s, expected %s', ...
            c, mat2str(nums), describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
