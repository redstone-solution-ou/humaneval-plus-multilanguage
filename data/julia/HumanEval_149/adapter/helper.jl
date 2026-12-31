function check(c, words::Vector{String}, expected::Vector{String})
    result = sorted_list_sum(words)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
