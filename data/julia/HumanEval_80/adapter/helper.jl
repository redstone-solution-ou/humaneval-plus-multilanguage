function check(c, s, expected)
    result = is_happy(s)
    if result !== expected
        error("case $c: is_happy($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
