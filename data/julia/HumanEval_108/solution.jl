# Sum of the decimal digits of `n`, where the leading digit carries the sign.
function signed_digit_sum(n::Integer)
    ds = digits(n)  # least significant first; all digits are <= 0 when n < 0
    return n < 0 ? 2 * last(ds) - sum(ds) : sum(ds)
end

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
    return count(n -> signed_digit_sum(n) > 0, arr)
end
