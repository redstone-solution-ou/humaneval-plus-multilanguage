function check(c, numbers::Vector{Int}, expected::Tuple{Int,Int})
    result = sum_product(numbers)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
