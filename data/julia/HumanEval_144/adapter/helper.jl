function check(c, x, n, expected)
    result = simplify(x, n)
    if result !== expected
        error("case $c: simplify($(repr(x)), $(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
