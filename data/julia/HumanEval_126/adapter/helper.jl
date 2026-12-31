function check(c, lst, expected)
    result = is_sorted(lst)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
