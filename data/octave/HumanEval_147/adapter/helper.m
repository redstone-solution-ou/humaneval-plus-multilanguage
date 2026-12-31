function check(c, n, expected)
    result = get_max_triples(n);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, ...
            strtrim(evalc('disp(result)')), strtrim(evalc('disp(expected)')));
    end
end
