# Sum of the decimal digits of `n`, where the leading digit carries the sign of `n`.
function signed_digit_sum(n::Int)::Int
    ds = digits(n)  # least significant first; every digit is <= 0 when n < 0
    return n < 0 ? 2 * ds[end] - sum(ds) : sum(ds)
end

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
    # The default algorithm of `sort` is stable, so ties keep their original order.
    return sort(nums; by=signed_digit_sum)
end
