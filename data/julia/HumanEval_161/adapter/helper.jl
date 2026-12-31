function check(c, s, expected)
    result = solve(s)
    if !(result isa AbstractString && result == expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
