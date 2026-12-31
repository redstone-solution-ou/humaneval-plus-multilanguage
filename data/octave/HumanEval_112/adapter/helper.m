function check(c, s, chars, expectedResult, expectedFlag)
    [result, flag] = reverse_delete(s, chars);
    okResult = ischar(result) && ...
        ((isempty(result) && isempty(expectedResult)) || isequal(result, expectedResult));
    okFlag = (islogical(flag) || isnumeric(flag)) && isscalar(flag) && ...
        flag == expectedFlag;
    if ~(okResult && okFlag)
        error('case %d: got (%s, %s), expected (%s, %s)', c, ...
            describe(result), describe(flag), ...
            describe(expectedResult), describe(expectedFlag));
    end
end

function text = describe(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    elseif (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = ['value of class ', class(value)];
    end
end
