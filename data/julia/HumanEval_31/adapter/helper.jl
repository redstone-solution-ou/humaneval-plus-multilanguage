function check(c, n::Int, expected::Bool)
    result = is_prime(n)
    if result !== expected
        error("case $c: is_prime($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
