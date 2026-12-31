function close_enough(a::Float64, b::Float64)
    return isequal(a, b) || abs(a - b) <= 1e-06 + 1e-7 * abs(b)
end

function check(c, numbers::Vector{Float64}, expected::Vector{Float64})
    result = rescale_to_unit(numbers)
    ok = result isa Vector{Float64} &&
         length(result) == length(expected) &&
         all(close_enough(a, b) for (a, b) in zip(result, expected))
    if !ok
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
