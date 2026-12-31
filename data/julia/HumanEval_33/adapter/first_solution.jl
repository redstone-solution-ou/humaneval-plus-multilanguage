"""
    sort_third(l::Vector{T})::Vector{T} where {T}

Return a new vector that is identical to `l` at every index except `1, 4, 7, ...`
(every third element, starting with the first). The values at the indices
`1, 4, 7, ...` are the values of `l` at those same indices, but sorted in
ascending order. The input `l` is not modified.

# Examples
```jldoctest
julia> sort_third([1, 2, 3])
3-element Vector{Int64}:
 1
 2
 3

julia> sort_third([5, 6, 3, 4, 8, 9, 2])
7-element Vector{Int64}:
 2
 6
 3
 4
 8
 9
 5
```
"""
function sort_third(l::Vector{T})::Vector{T} where {T}
    result = copy(l)
    result[1:3:end] = sort(l[1:3:end])
    return result
end
