function check(c, arr, expected)
    result = can_arrange(arr);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = sprintf('a value of class %s', class(result));
        end
        error('case %d: can_arrange returned %s, expected %d', c, shown, expected);
    end
end
