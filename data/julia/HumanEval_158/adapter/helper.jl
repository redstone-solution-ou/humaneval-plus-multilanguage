function check(c, words::Vector{String}, expected::String)
    result = find_max(words)
    if !isequal(result, expected)
        error("case $c: find_max returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
