function check(c, x::Float64, y::Float64, z::Float64, expected::Float64)
    result = triangle_area(x, y, z)
    if !(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
        error("case $c: triangle_area($x, $y, $z) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
