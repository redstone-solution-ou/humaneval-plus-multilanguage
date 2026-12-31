function check(c, a, b, expected)
    result = string_xor(a, b)
    if !isequal(result, expected)
        error("case $c: string_xor($(repr(a)), $(repr(b))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
