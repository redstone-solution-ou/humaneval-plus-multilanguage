"""
    common(l1::Vector{Int}, l2::Vector{Int}) -> Vector{Int}

Return the sorted unique common elements of two vectors.

# Examples
```jldoctest
julia> common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121])
3-element Vector{Int64}:
   1
   5
 653

julia> common([5, 3, 2, 8], [3, 2])
2-element Vector{Int64}:
 2
 3
```
"""
function common(l1::Vector{Int}, l2::Vector{Int})::Vector{Int}
    return sort(intersect(l1, l2))
end
