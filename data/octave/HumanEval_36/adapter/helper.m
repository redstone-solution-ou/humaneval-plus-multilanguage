function check(c, n, expected)
    result = fizz_buzz(n);
    if ~(isnumeric(result) && isreal(result) && isscalar(result))
        error('case %d: expected a real numeric scalar %d, got a %s of size %s: %s', ...
            c, expected, class(result), mat2str(size(result)), disp(result));
    end
    if double(result) ~= expected
        error('case %d: got %.17g, expected %d', c, double(result), expected);
    end
end
