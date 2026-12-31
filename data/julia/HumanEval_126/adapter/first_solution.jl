"""
    is_sorted(lst::Vector{Int}) -> Bool

Given a vector of numbers, return whether or not they are sorted in ascending
order. If the vector has more than 1 duplicate of the same number, return
`false`. Assume no negative numbers and only integers.

# Examples
```jldoctest
julia> is_sorted([5])
true

julia> is_sorted([1, 2, 3, 4, 5])
true

julia> is_sorted([1, 3, 2, 4, 5])
false

julia> is_sorted([1, 2, 3, 4, 5, 6])
true

julia> is_sorted([1, 2, 3, 4, 5, 6, 7])
true

julia> is_sorted([1, 3, 2, 4, 5, 6, 7])
false

julia> is_sorted([1, 2, 2, 3, 3, 4])
true

julia> is_sorted([1, 2, 2, 2, 3, 4])
false
```
"""
function is_sorted(lst::Vector{Int})::Bool
    issorted(lst) || return false
    # In a sorted vector, three equal values are always adjacent.
    return all(i -> lst[i] != lst[i - 2], 3:length(lst))
end
