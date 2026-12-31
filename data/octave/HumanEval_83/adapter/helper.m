function check(c, n, expected)
    result = starts_one_ends(n);
    if ~(isnumeric(result) && isequal(result, expected))
        if isnumeric(result) && isscalar(result)
            shown = sprintf('%.17g', result);
        else
            shown = sprintf('a %s value of size [%s]', class(result), num2str(size(result)));
        end
        error('case %d: got %s, expected %.17g', c, shown, expected);
    end
end
