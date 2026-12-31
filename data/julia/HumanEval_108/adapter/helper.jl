function check(c, arr, expected)
    result = count_nums(arr)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
