function check(c, paren_string, expected)
    result = parse_nested_parens(paren_string);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = [class(x), ' ', strtrim(evalc('disp(x)'))];
    end
end
