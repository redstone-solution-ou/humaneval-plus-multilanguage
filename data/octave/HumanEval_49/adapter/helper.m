function check(c, n, p, expected)
    result = modp(n, p);
    if ~(isnumeric(result) && isequal(result, expected))
        shown = strtrim(evalc('disp(result)'));
        error('case %d: modp(%d, %d) returned %s, expected %d', c, n, p, shown, expected);
    end
end
