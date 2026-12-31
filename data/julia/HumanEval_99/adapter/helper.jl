function check(c, value, expected)
    result = closest_integer(value)
    if !(result isa Integer && result == expected)
        error("case $c: closest_integer($(repr(value))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
