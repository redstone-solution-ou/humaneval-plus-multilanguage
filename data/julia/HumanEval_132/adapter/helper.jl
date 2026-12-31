function check(c, brackets, expected)
    result = is_nested(brackets)
    if result !== expected
        error("case $c: is_nested($(repr(brackets))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
