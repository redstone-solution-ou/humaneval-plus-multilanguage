function check(c, grid::Matrix{Int}, k::Int, expected::Vector{Int})
    result = min_path(grid, k)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
