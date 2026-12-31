function check(c, n, expected)
    result = largest_prime_factor(n)
    if !isequal(result, expected)
        error("case $c: largest_prime_factor($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
