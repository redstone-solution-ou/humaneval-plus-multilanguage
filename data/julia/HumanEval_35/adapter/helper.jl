matches(result, expected) = false
matches(result::Real, expected::Integer) = result == expected
matches(result::Real, expected::AbstractFloat) =
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)

function check(c, l, expected)
    result = max_element(l)
    if !matches(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
