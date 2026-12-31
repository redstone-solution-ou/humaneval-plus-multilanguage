function check(c, numbers, expected)
    result = mean_absolute_deviation(numbers);
    ok = isnumeric(result) && isreal(result) && isscalar(result);
    if ok
        actual = double(result);
        ok = isequal(actual, expected) || ...
            abs(actual - expected) <= 1e-06 + 1e-7 * abs(expected);
    end
    if ~ok
        if isnumeric(result) || islogical(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: mean_absolute_deviation returned %s, expected %s', ...
            c, shown, mat2str(expected));
    end
end
