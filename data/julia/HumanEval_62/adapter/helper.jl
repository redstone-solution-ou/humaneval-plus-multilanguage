function isclose(result::Float64, expected::Float64)
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, xs::Vector{Float64}, expected::Vector{Float64})
    result = derivative(copy(xs))
    ok = length(result) == length(expected) &&
         all(isclose(r, e) for (r, e) in zip(result, expected))
    if !ok
        error("case $c: derivative($xs) returned $result, expected $expected")
    end
    return nothing
end
