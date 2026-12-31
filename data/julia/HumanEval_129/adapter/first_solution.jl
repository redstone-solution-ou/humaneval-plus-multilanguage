"""
    min_path(grid::Matrix{Int}, k::Int) -> Vector{Int}

Given an `N`×`N` matrix `grid` (`N >= 2`) and a positive integer `k`, find the
minimum path of length `k` in the grid. Every integer in the range `1:N^2`
appears exactly once in the cells of the grid.

A path can start from any cell, and each step moves to a neighbor cell, that is,
a cell that shares an edge with the current cell. A path cannot go off the grid.
A path of length `k` visits exactly `k` cells, which are not necessarily
distinct.

A path `A` is less than a path `B` (both of length `k`) if the vector of the
values on the cells that `A` goes through, in order, is lexicographically less
than the corresponding vector for `B`. In other words, there is an index `i`
(`1 <= i <= k`) such that `a[i] < b[i]` and `a[j] == b[j]` for every `j` with
`1 <= j < i`, where `a` and `b` are these vectors.

Return the vector of the values on the cells that the minimum path goes through,
in order. The answer is guaranteed to be unique.

# Examples
```julia-repl
julia> min_path([1 2 3; 4 5 6; 7 8 9], 3)
3-element Vector{Int64}:
 1
 2
 1

julia> min_path([5 9 3; 4 1 6; 7 8 2], 1)
1-element Vector{Int64}:
 1
```
"""
function min_path(grid::Matrix{Int}, k::Int)::Vector{Int}
    # The best path starts at 1 and alternates with the smallest neighbor of 1.
    start = argmin(grid)
    smallest = typemax(Int)
    for (di, dj) in ((-1, 0), (1, 0), (0, -1), (0, 1))
        cell = start + CartesianIndex(di, dj)
        if checkbounds(Bool, grid, cell)
            smallest = min(smallest, grid[cell])
        end
    end
    return [isodd(i) ? 1 : smallest for i in 1:k]
end
