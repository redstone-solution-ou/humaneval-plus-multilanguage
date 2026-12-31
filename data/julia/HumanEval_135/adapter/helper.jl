function check(c, arr, expected)
    result = can_arrange(arr)
    if result != expected
        error("case $c: can_arrange($(repr(arr))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
