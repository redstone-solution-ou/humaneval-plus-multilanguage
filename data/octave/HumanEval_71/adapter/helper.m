function check(c, x, y, z, expected)
    result = triangle_area(x, y, z);
    if ~(isnumeric(result) && isscalar(result))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %.17g', c, shown, expected);
    end
    result = double(result);
    if ~(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
        error('case %d: got %.17g, expected %.17g', c, result, expected);
    end
end
