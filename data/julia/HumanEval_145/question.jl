"""
    order_by_points(nums::Vector{Int})::Vector{Int}

Return a new vector with the integers of `nums` sorted in ascending order
according to the sum of their digits.

Note: if there are several items with similar sum of their digits, order them
based on their index in the original vector.

# Examples
```jldoctest
julia> order_by_points([1, 11, -1, -11, -12]) == [-1, -11, 1, -12, 11]
true

julia> order_by_points(Int[]) == Int[]
true
```
"""
function order_by_points(nums::Vector{Int})::Vector{Int}
    error("not implemented")
end
