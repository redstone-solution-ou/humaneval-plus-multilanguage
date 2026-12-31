"""
    sort_even(l::Vector{T})::Vector{T} where {T<:Real}

Return a new vector that is identical to `l` at the odd positions, while its values at
the even positions are the values of `l` at the even positions, but sorted in ascending
order.

Positions are counted from zero at the start of the vector: the even positions
0, 2, 4, ... are the Julia indices 1, 3, 5, ..., and the odd positions 1, 3, 5, ... are
the Julia indices 2, 4, 6, .... The input `l` is not modified.

# Examples
```jldoctest
julia> sort_even([1, 2, 3])
3-element Vector{Int64}:
 1
 2
 3

julia> sort_even([5, 6, 3, 4])
4-element Vector{Int64}:
 3
 6
 5
 4
```
"""
function sort_even(l::Vector{T})::Vector{T} where {T<:Real}
    result = copy(l)
    result[1:2:end] = sort(l[1:2:end])
    return result
end
