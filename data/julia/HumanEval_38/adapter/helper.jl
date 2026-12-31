function check(c, s, expected)
    result = decode_cyclic(s)
    if !isequal(result, expected)
        error("case $c: decode_cyclic($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
