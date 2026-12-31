function check(c, n::Int, expected::BigInt)
    result = special_factorial(n)
    if result != expected
        error("case $c: special_factorial($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
