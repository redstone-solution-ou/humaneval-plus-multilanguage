function floats_match(result, expected::Float64)
    result isa Real || return false
    isequal(result, expected) && return true
    (isfinite(result) && isfinite(expected)) || return result == expected
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, a::Float64, h::Float64, expected::Float64)
    result = triangle_area(a, h)
    if !floats_match(result, expected)
        error("case $c: triangle_area($a, $h) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
