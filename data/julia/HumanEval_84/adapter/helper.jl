function check(c, n, expected)
    result = solve(n)
    if !isequal(result, expected)
        error("case $c: solve($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
