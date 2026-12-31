function check(c, arr, expected)
    result = pluck(arr)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
