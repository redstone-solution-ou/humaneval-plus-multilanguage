function check(c, n, expected)
    result = get_odd_collatz(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
