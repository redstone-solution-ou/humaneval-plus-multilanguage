function check(c, s0, s1, expected)
    result = same_chars(s0, s1)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
