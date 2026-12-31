"""
    max_fill(grid::Vector{Vector{Int}}, capacity::Int)::Int

You are given a rectangular grid of wells. Each row represents a single well,
and each `1` in a row represents a single unit of water.
Each well has a corresponding bucket that can be used to extract water from it,
and all buckets have the same capacity.
Your task is to use the buckets to empty the wells.
Return the number of times you need to lower the buckets.

# Examples
```jldoctest
julia> max_fill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1)
6

julia> max_fill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2)
5

julia> max_fill([[0, 0, 0], [0, 0, 0]], 5)
0
```

# Constraints
- all wells have the same length
- `1 <= length(grid) <= 10^2`
- `1 <= length(grid[i]) <= 10^2`
- `grid[i][j]` is `0` or `1`
- `1 <= capacity <= 10`
"""
function max_fill(grid::Vector{Vector{Int}}, capacity::Int)::Int
    return sum(well -> cld(sum(well), capacity), grid; init=0)
end
