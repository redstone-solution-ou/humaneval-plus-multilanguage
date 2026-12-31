function check(c, numbers, threshold, expected)
    result = has_close_elements(numbers, threshold)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
