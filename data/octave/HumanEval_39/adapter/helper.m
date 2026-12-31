function check(c, n, expected_digits)
% expected_digits holds the decimal digits of the expected int64 value,
% so that no precision is lost above flintmax.
    expected = int64(0);
    for k = 1:numel(expected_digits)
        digit = int64(double(expected_digits(k)) - double('0'));
        expected = expected * int64(10) + digit;
    end
    result = prime_fib(n);
    if ~(isa(result, 'int64') && isscalar(result) && result == expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: prime_fib(%d) returned %s (class %s), expected %s (class int64)', ...
              c, n, shown, class(result), expected_digits);
    end
end
