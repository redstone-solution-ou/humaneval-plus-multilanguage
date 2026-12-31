function check(c, l, expected)
    result = pairs_sum_to_zero(l)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
