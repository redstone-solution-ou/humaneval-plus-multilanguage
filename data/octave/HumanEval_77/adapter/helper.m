function check(c, a, expected)
    result = iscube(a);
    if ~isequal(result, expected)
        error('case %d: iscube(%.17g) returned %s, expected %s', ...
            c, a, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = sprintf('a value of class %s', class(x));
    end
end
