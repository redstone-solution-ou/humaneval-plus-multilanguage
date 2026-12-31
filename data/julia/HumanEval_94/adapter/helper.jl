function check(c, numbers, expected)
    result = largest_prime_digit_sum(numbers)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
