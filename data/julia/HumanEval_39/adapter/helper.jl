function check(c, n, expected)
    result = prime_fib(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
