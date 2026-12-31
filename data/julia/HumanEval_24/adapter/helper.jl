function check(c, n::Int, expected::Int)
    result = largest_divisor(n)
    if result != expected
        error("case $c: largest_divisor($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
