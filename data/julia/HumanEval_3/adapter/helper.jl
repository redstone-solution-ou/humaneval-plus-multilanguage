function check(c, operations, expected)
    result = below_zero(operations)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
