function check(c, numbers::Vector{Int}, expected::Vector{Int})
    result = remove_duplicates(numbers)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
