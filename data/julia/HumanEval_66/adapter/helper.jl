function check(c, s, expected)
    result = digit_sum(s)
    if result != expected
        error("case $c: digit_sum($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
