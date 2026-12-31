function check(c, grid, capacity, expected)
    result = max_fill(grid, capacity)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
