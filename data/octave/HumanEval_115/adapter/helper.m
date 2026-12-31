function check(c, grid, capacity, expected)
    result = max_fill(grid, capacity);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: max_fill returned %s, expected %s', c, shown, mat2str(expected));
    end
end
