function check(c, decimal, expected)
    result = decimal_to_binary(decimal)
    if result != expected
        error("case $c: decimal_to_binary($decimal) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
