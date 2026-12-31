"""
    pairs_sum_to_zero(l::Vector{Int}) -> Bool

Return `true` if there are two distinct elements in the vector `l` (that is,
elements at two different positions) that sum to zero, and `false` otherwise.

# Examples
```jldoctest
julia> pairs_sum_to_zero([1, 3, 5, 0])
false

julia> pairs_sum_to_zero([1, 3, -2, 1])
false

julia> pairs_sum_to_zero([1, 2, 3, 7])
false

julia> pairs_sum_to_zero([2, 4, -5, 3, 5, 7])
true

julia> pairs_sum_to_zero([1])
false
```
"""
function pairs_sum_to_zero(l::Vector{Int})::Bool
    seen = Set{Int}()
    for x in l
        # typemin(Int) has no opposite in Int: its negation wraps around.
        x == typemin(Int) && continue
        -x in seen && return true
        push!(seen, x)
    end
    return false
end
