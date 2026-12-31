function check(c, x, y, z, expected)
    result = any_int(x, y, z);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if isnumeric(v) || islogical(v) || ischar(v)
        s = mat2str(v);
    else
        s = ['a value of class ', class(v)];
    end
end

function v = parse_int64(text)
% Reads a decimal int64 exactly, also beyond 2^53. It accumulates
% negative values, so that the minimum of int64 does not saturate.
    negative = text(1) == '-';
    if negative
        text = text(2:end);
    end
    v = int64(0);
    for k = 1:numel(text)
        v = v * int64(10) - int64(text(k) - '0');
    end
    if ~negative
        v = -v;
    end
end
