"""
    pluck(arr::Vector{Int})::Vector{Int}

Given a vector `arr` representing a branch of a tree that has non-negative integer
nodes, pluck one of the nodes and return it.

The plucked node is the node with the smallest even value. If several nodes have the
same smallest even value, pluck the one with the smallest index.

Return the plucked node as a two-element vector `[smallest_value, index]`, where `index`
is the **zero-based** position of the node in `arr` (the first node has index 0).
If `arr` is empty or has no even values, return an empty vector.

# Constraints
- `length(arr) <= 10000`
- every node value is `>= 0`

# Examples
```jldoctest
julia> pluck([4, 2, 3])  # 2 is the smallest even value, at zero-based index 1
2-element Vector{Int64}:
 2
 1

julia> pluck([1, 2, 3])  # 2 is the smallest even value, at zero-based index 1
2-element Vector{Int64}:
 2
 1

julia> pluck(Int[])
Int64[]

julia> pluck([5, 0, 3, 0, 4, 2])  # there are two zeros, the first one is chosen
2-element Vector{Int64}:
 0
 1
```
"""
function pluck(arr::Vector{Int})::Vector{Int}
    best = 0  # one-based position of the best node so far, 0 if there is none
    for (i, value) in pairs(arr)
        if iseven(value) && (best == 0 || value < arr[best])
            best = i
        end
    end
    return best == 0 ? Int[] : [arr[best], best - 1]
end
