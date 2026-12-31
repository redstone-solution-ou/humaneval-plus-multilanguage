function check(c, a::Int, b::Int, expected::Int)
    result = greatest_common_divisor(a, b)
    if result != expected
        error("case $c: greatest_common_divisor($a, $b) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
