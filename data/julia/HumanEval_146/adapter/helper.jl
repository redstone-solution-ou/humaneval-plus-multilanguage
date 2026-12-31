function check(c, nums, expected)
    result = special_filter(nums)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
