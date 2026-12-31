function check(c, a::Int, expected::Bool)
    result = is_multiply_prime(a)
    if result !== expected
        error("case $c: is_multiply_prime($a) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
