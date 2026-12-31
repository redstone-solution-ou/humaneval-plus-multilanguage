function check(c, side1, side2, side3, expected)
    result = right_angle_triangle(side1, side2, side3);
    if ~((islogical(result) || isnumeric(result)) && isequal(result, expected))
        if islogical(result) || isnumeric(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected));
    end
end
