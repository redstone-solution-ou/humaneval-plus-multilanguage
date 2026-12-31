"""
    count_nums(arr::AbstractVector{<:Integer}) -> Int

Return the number of elements of `arr` whose sum of digits is greater than 0.

If a number is negative, then its first signed digit is negative: for example,
`-123` has the signed digits `-1`, `2` and `3`.

The elements can be arbitrarily large integers (`BigInt`).

# Examples
```jldoctest
julia> count_nums(Int[])
0

julia> count_nums([-1, 11, -11])
1

julia> count_nums([1, 1, 2])
3
```
"""
function count_nums(arr::AbstractVector{<:Integer})::Int
    error("not implemented")
end
