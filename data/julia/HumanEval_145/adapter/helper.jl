function check(c, nums, expected)
    result = order_by_points(nums)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
