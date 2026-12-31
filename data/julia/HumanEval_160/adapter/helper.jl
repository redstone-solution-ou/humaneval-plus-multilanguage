function check(c, operators, operands, expected)
    result = do_algebra(operators, operands)
    if result != expected
        error("case $c: do_algebra($(repr(operators)), $(repr(operands))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
