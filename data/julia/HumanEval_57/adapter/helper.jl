function check(c, xs, expected)
    result = monotonic(xs)
    if result !== expected
        error("case $c: monotonic returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
