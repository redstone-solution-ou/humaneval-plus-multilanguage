function check(c, nums::Vector{Int}, expected::Int)
    result = min_subarray_sum(nums)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
