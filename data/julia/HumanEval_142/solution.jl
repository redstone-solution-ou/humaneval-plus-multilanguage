"""
    sum_squares(lst::Vector{Int})::BigInt

Return the sum of the entries of `lst` after transforming them by index, where
indices are counted from zero (the first entry has index 0, the second has
index 1, and so on):

- an entry whose index is a multiple of 3 is squared;
- an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
- every other entry is left unchanged.

The result is a `BigInt`, because the sum may not fit in an `Int`. The sum of
an empty vector is 0.

# Examples
```jldoctest
julia> sum_squares([1, 2, 3])
6

julia> sum_squares(Int[])
0

julia> sum_squares([-1, -5, 2, -1, -5])
-126
```
"""
function sum_squares(lst::Vector{Int})::BigInt
    total = big(0)
    for (position, value) in enumerate(lst)
        index = position - 1
        if index % 3 == 0
            total += big(value)^2
        elseif index % 4 == 0
            total += big(value)^3
        else
            total += value
        end
    end
    return total
end
