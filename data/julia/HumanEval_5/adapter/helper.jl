function check(c, numbers::Vector{Int}, delimiter::Int, expected::Vector{Int})
    result = intersperse(numbers, delimiter)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
