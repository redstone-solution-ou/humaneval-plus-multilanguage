function check(c, number, expected)
    result = truncate_number(number);
    if ~(isnumeric(result) && isreal(result) && isscalar(result))
        error('case %d: got %s, expected %.17g', c, describe(result), expected);
    end
    if ~(abs(double(result) - expected) <= 1e-06 + 1e-7 * abs(expected))
        error('case %d: got %.17g, expected %.17g', c, double(result), expected);
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
