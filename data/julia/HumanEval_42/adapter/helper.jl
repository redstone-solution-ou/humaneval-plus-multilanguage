matches(result, expected) = false

matches(result::AbstractVector{<:Integer}, expected::Vector{Int64}) = result == expected

function matches(result::AbstractVector{<:Real}, expected::Vector{Float64})
    length(result) == length(expected) || return false
    return all(abs(r - e) <= 1e-06 + 1e-7 * abs(e) for (r, e) in zip(result, expected))
end

function check(c, l, expected)
    result = incr_list(l)
    if !matches(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
