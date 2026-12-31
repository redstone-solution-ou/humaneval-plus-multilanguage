function check(c, numbers::Vector{Float64}, expected::Float64)
    result = mean_absolute_deviation(numbers)
    ok = result isa Float64 &&
         (isequal(result, expected) || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
    if !ok
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
