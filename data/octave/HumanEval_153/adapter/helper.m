function check(c, class_name, extensions, expected)
    result = Strongest_Extension(class_name, extensions);
    if ~(ischar(result) && strcmp(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if ischar(x) && size(x, 1) <= 1
        s = ['''', x, ''''];
    else
        s = [class(x), ' ', strtrim(evalc('disp(x)'))];
    end
end
