function check(c, lst, expected)
    result = sum_squares(lst);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && isreal(result))
        error('case %d: got a %s of size %s, expected the number %.17g', ...
            c, class(result), mat2str(size(result)), expected);
    end
    if double(result) ~= expected
        error('case %d: got %.17g, expected %.17g', c, double(result), expected);
    end
end
