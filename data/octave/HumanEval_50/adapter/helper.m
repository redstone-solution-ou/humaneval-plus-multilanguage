function check(c, s, expected)
    result = decode_shift(s);
    ok = ischar(result) && (isequal(result, expected) || ...
        (isempty(result) && isempty(expected)));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(v)
    if ischar(v) && (isempty(v) || size(v, 1) == 1)
        text = ['''', v(:).', ''''];
    elseif (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        text = mat2str(v);
    else
        text = ['a value of class ', class(v)];
    end
end
