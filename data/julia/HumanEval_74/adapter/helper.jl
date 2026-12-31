function check(c, lst1::Vector{String}, lst2::Vector{String}, expected::Vector{String})
    result = total_match(lst1, lst2)
    if !(result isa Vector{String} && result == expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
