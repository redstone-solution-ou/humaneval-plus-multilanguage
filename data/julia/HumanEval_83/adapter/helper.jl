function check(c, n, expected)
    result = starts_one_ends(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
