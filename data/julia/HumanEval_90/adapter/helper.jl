function check(c, numbers::Vector{Int}, expected::Union{Int,Nothing})
    result = next_smallest(numbers)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
