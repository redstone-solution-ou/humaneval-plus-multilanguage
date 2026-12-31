function check(c, map_keys, map_values, expected)
    dict = containers.Map('KeyType', 'char', 'ValueType', 'any');
    for i = 1:numel(map_keys)
        dict(map_keys{i}) = map_values{i};
    end
    result = check_dict_case(dict);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
