function check(c, l, expected)
    result = triples_sum_to_zero(l);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, value_text(result), value_text(expected));
    end
end

function text = value_text(value)
    if (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
