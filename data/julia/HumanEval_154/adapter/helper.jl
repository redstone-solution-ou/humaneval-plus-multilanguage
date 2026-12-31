function check(c, a, b, expected)
    result = cycpattern_check(a, b)
    if result !== expected
        error("case $c: cycpattern_check($(repr(a)), $(repr(b))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
