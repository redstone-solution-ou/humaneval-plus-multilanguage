function check(c, s, chars, expected)
    result = reverse_delete(s, chars)
    if !isequal(result, expected)
        error("case $c: reverse_delete($(repr(s)), $(repr(chars))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
