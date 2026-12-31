same_value(result, expected) = result == expected

function same_value(result, expected::Float64)
    return result isa Real && abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function same_vector(result, expected)
    return result isa AbstractVector &&
           length(result) == length(expected) &&
           all(same_value(r, e) for (r, e) in zip(result, expected))
end

function check(c, l, expected)
    result = sort_even(l)
    if !same_vector(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
