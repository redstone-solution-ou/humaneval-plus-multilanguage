function check(c, arr, k, expected)
    result = k_largest(arr, k)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
