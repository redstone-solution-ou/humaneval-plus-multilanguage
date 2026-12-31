function check(c, numbers, expected)
    result = triples_sum_to_zero(numbers)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
