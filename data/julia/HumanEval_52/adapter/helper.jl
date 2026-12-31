function check(c, numbers, threshold, expected)
    result = below_threshold(numbers, threshold)
    if result !== expected
        error("case $c: below_threshold($(repr(numbers)), $(repr(threshold))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
