function check(c, planet1, planet2, expected)
    result = bf(planet1, planet2)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
