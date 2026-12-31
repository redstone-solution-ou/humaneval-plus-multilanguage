function check(c, arr::Vector{Int}, expected::Union{Int,Nothing})
    input = repr(arr)
    result = prod_signs(arr)
    if result !== expected
        error("case $c: prod_signs($input) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
