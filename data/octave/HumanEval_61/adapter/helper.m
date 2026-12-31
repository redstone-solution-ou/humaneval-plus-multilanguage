function check(c, brackets, expected)
    result = correct_bracketing(brackets);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && result == expected)
        error('case %d: correct_bracketing(''%s'') returned %s, expected %s', ...
            c, brackets, describe(result), describe(expected));
    end
end

function text = describe(value)
    if islogical(value) && isscalar(value)
        if value
            text = 'true';
        else
            text = 'false';
        end
    elseif isnumeric(value) || islogical(value) || ischar(value)
        text = sprintf('%s %s', class(value), mat2str(value));
    else
        text = sprintf('a value of class %s', class(value));
    end
end
