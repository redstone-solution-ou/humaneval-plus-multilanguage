function check(c, str, substring, expected)
    result = how_many_times(str, substring)
    if result != expected
        error("case $c: how_many_times($(repr(str)), $(repr(substring))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
