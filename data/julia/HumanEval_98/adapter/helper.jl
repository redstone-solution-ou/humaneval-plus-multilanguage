function check(c, s, expected)
    result = count_upper(s)
    if result != expected
        error("case $c: count_upper($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
