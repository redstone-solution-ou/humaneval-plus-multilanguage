function check(c, numbers::Vector{Int}, expected::Int)
    result = search(numbers)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
