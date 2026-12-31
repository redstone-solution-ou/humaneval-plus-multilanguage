function check(c, x, base, expected)
    result = change_base(x, base);
    if ~(ischar(result) && isequal(size(result), size(expected)) && all(result == expected))
        error('case %d: change_base(%d, %d) returned %s, expected %s', ...
            c, x, base, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isrow(value) || isempty(value))
        text = ['''', value, ''''];
    else
        dims = strtrim(sprintf('%d ', size(value)));
        text = sprintf('%s of size [%s]: %s', class(value), dims, strtrim(evalc('disp(value)')));
    end
end
