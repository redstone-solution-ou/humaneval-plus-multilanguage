function check(c, values, expected)
    result = filter_integers(values);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isa(result, 'int64') && isequal(size(result), size(expected)) ...
            && all(result == expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        text = mat2str(x);
        if ~ischar(x)
            text = [class(x), ' ', text];
        end
    else
        text = ['a value of class ', class(x)];
    end
end
