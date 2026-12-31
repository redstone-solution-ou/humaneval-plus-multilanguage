function check(c, arr::Vector{Int}, expected::Int)
    result = smallest_change(arr)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
