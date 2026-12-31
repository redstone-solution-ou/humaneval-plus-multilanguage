function check(c, test, expected_keys, expected_values)
    result = histogram(test);
    ok = isa(result, 'containers.Map') && double(result.Count) == numel(expected_keys);
    if ok
        for i = 1:numel(expected_keys)
            if ~isKey(result, expected_keys{i}) || ~isequal(result(expected_keys{i}), expected_values(i))
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, describe_result(result), ...
            describe_pairs(expected_keys, num2cell(expected_values)));
    end
end

function s = describe_result(result)
    if isa(result, 'containers.Map')
        s = describe_pairs(keys(result), values(result));
    else
        s = describe_value(result);
    end
end

function s = describe_pairs(names, vals)
    parts = cell(1, numel(names));
    for i = 1:numel(names)
        parts{i} = [describe_value(names{i}), ' -> ', describe_value(vals{i})];
    end
    s = ['{', strjoin(parts, ', '), '}'];
end

function s = describe_value(v)
    if ischar(v) && (isempty(v) || size(v, 1) == 1)
        s = ['''', v, ''''];
    elseif (isnumeric(v) || islogical(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = ['a value of class ', class(v)];
    end
end
