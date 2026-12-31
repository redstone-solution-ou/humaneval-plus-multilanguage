function check(c, num, expected)
    result = hex_key(num)
    if !isequal(result, expected)
        error("case $c: hex_key($(repr(num))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
