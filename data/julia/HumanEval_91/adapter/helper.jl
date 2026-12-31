function check(c, s, expected)
    result = is_bored(s)
    if result != expected
        error("case $c: is_bored($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
