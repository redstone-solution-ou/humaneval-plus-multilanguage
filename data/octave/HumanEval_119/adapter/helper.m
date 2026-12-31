function check(c, lst, expected)
    result = match_parens(lst);
    if ~(ischar(result) && (isequal(result, expected) || (isempty(result) && isempty(expected))))
        error('case %d: match_parens returned %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value)
    if ischar(value)
        text = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value)) && ismatrix(value)
        text = [class(value), ' ', mat2str(value)];
    else
        text = ['a value of class ', class(value)];
    end
end
