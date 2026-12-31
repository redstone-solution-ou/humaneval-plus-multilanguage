function check(c, nums, expected)
    result = minSubArraySum(nums);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        error('case %d: minSubArraySum returned %s, expected %s', ...
            c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
