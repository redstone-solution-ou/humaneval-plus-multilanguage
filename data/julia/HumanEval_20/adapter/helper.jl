function is_close(result::Float64, expected::Float64)
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, numbers::Vector{Float64}, expected::Tuple{Float64, Float64})
    result = find_closest_elements(numbers)
    ok = result isa Tuple{Float64, Float64} &&
         is_close(result[1], expected[1]) &&
         is_close(result[2], expected[2])
    if !ok
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
