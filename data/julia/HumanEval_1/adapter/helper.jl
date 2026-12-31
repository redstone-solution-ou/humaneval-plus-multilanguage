function check(c, paren_string, expected)
    result = separate_paren_groups(paren_string)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
