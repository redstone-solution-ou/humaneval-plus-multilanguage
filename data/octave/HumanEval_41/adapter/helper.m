function check(c, n_text, expected_text)
    % The integers come as decimal text, because a double literal
    % cannot hold every int64 value.
    n = parse_int64(n_text);
    expected = parse_int64(expected_text);
    result = car_race_collision(n);
    if ~(isa(result, 'int64') && isscalar(result) && result == expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: car_race_collision(%s) returned %s (%s), expected %s (int64)', ...
            c, n_text, shown, class(result), expected_text);
    end
end

function value = parse_int64(text)
    % Accumulate with the sign of the number, so that intmin is exact too.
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
