function check(c, dict, expected)
    result = check_dict_case(dict)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
