function check(c, x, y, z, expected)
    result = any_int(x, y, z)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
