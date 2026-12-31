function check(c, arr, expected)
    result = move_one_ball(arr)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
