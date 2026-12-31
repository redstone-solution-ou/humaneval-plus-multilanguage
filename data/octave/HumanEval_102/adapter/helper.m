function check(c, x, y, expected)
    result = choose_num(x, y);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: choose_num(%d, %d) returned %s, expected %d', c, x, y, shown, expected);
    end
end
