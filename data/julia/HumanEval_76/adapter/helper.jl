function check(c, x, n, expected)
    result = is_simple_power(x, n)
    if result !== expected
        error("case $c: is_simple_power($x, $n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
