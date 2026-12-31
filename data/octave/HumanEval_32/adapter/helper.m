function check(c, xs, expected)
    got = find_zero(xs);
    ok = isnumeric(got) && isscalar(got) && isreal(got);
    if ok
        x = double(got);
        ok = isfinite(x) && abs(check_eval(xs, x)) <= 1e-4;
        if ~ok && isfinite(x)
            d = 1e-6 * max(1, abs(x));
            lo = check_eval(xs, x - d);
            hi = check_eval(xs, x + d);
            ok = lo == 0 || hi == 0 || (lo < 0 && hi > 0) || (lo > 0 && hi < 0);
        end
    end
    if ~ok
        error('case %d: find_zero(%s) returned %s, which is not a zero of the function; expected a zero such as %s', ...
            c, mat2str(xs, 17), check_show(got), mat2str(expected, 17));
    end
end

function y = check_eval(xs, x)
    y = 0;
    for i = 1:numel(xs)
        y = y + xs(i) * x^(i - 1);
    end
end

function s = check_show(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = ['a value of class ', class(v)];
    end
end
