function check(c, a, expected)
    result = iscube(a)
    if result !== expected
        error("case $c: iscube($a) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
