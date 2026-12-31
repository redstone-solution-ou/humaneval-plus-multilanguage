function check(c, n::Int, expected::Int)
    result = sum_to_n(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
