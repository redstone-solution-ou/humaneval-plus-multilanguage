function check(c, l, expected)
    result = median(l);
    if ~(isnumeric(result) && isreal(result) && isscalar(result))
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
    tol = 1e-06 + 1e-7 * abs(expected);
    if ~(abs(double(result) - expected) <= tol)
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function s = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        s = mat2str(value, 17);
    else
        s = sprintf('a value of class %s and size %s', class(value), mat2str(size(value)));
    end
end
