function check(c, n, x, y, expected)
    result = x_or_y(n, x, y);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: x_or_y(%d, %d, %d) returned %s, expected %d', c, n, x, y, shown, expected);
    end
end
