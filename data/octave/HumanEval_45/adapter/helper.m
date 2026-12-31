function check(c, a, h, expected)
    result = triangle_area(a, h);
    if ~(isnumeric(result) && isreal(result) && isscalar(result))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %.17g', c, shown, expected);
    end
    result = double(result);
    if isequaln(result, expected)
        return;
    end
    ok = isfinite(result) && isfinite(expected) && ...
        abs(result - expected) <= 1e-06 + 1e-7 * abs(expected);
    if ~ok
        error('case %d: got %.17g, expected %.17g', c, result, expected);
    end
end
