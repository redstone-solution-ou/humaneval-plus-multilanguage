function check(c, n::Int, expected::Bool)
    result = is_equal_to_sum_even(n)
    if result !== expected
        error("case $c: is_equal_to_sum_even($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
