function check(c, l1, l2, expected)
    result = common(l1, l2)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
