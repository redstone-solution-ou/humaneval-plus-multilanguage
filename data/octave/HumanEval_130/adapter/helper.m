function check(c, n, expected)
    result = tri(n);
    ok = isnumeric(result) && isequal(size(result), size(expected));
    if ok
        tol = 1e-06 + 1e-7 * abs(expected);
        ok = all(abs(double(result) - expected) <= tol);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function s = show(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = sprintf('a value of class %s and size %s', class(x), mat2str(size(x)));
    end
end
