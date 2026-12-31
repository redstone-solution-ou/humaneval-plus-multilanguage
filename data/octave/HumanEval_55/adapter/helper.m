function check(c, n, expected_text)
    % The expected value is a decimal string, so that no digit is lost
    % above flintmax.
    expected = parse_int64(expected_text);
    result = fib(n);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: got %s, expected %s', c, shown, expected_text);
    end
end

function value = parse_int64(text)
    negative = text(1) == '-';
    if negative
        text = text(2:end);
    end
    value = int64(0);
    for k = 1:numel(text)
        digit = int64(double(text(k)) - double('0'));
        if negative
            value = value * int64(10) - digit;
        else
            value = value * int64(10) + digit;
        end
    end
end
