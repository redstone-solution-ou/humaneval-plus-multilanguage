function check(c, n::Int, x::Int, y::Int, expected::Int)
    result = x_or_y(n, x, y)
    if result != expected
        error("case $c: x_or_y($n, $x, $y) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
