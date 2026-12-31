function check(c, brackets, expected)
    result = correct_bracketing(brackets);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && result == expected)
        error('case %d: correct_bracketing(''%s'') returned %s, expected %s', ...
            c, brackets, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if islogical(v) && isscalar(v)
        if v
            s = 'true';
        else
            s = 'false';
        end
    elseif isnumeric(v) && isscalar(v) && isreal(v)
        s = sprintf('%g', double(v));
    else
        s = sprintf('a value of class %s', class(v));
    end
end
