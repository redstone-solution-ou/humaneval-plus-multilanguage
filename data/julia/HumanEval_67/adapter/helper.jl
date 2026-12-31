function check(c, s, n, expected)
    result = fruit_distribution(s, n)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
