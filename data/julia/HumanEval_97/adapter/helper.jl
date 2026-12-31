function check(c, a::Int, b::Int, expected::Int)
    result = multiply(a, b)
    if result != expected
        error("case $c: multiply($a, $b) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
