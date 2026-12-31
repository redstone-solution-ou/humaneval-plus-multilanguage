function check(c, n, expected)
    result = odd_digits_product(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
