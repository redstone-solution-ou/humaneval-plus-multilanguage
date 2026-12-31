function check(c, lst, expected)
    result = sum_squares(lst);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result, 17);
        else
            shown = sprintf('a value of class %s', class(result));
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected, 17));
    end
end
