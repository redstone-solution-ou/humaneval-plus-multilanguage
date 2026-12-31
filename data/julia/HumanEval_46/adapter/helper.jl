function check(c, n::Int, expected::BigInt)
    result = fib4(n)
    if !(result isa BigInt && result == expected)
        error("case $c: fib4($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
