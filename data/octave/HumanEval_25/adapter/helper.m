function check(c, n, expected)
    result = factorize(n);
    ok = isnumeric(result) && isreal(result) ...
        && (isrow(result) || (isempty(result) && isempty(expected))) ...
        && isequal(result, expected);
    if ~ok
        error('case %d: factorize(%s) returned %s, expected %s', ...
            c, mat2str(n, 17), describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s and size %s', ...
            class(value), mat2str(size(value)));
    end
end
