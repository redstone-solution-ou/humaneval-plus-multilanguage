function isclose(result::Float64, expected::Float64)
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, l::Vector{Float64}, expected::Vector{Float64})
    result = get_positive(copy(l))
    if length(result) != length(expected) || !all(isclose.(result, expected))
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
