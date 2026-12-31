"""
    is_equal_to_sum_even(n::Int) -> Bool

Return `true` if the integer `n` can be written as the sum of exactly 4 positive
even numbers, and `false` otherwise.

# Examples
```jldoctest
julia> is_equal_to_sum_even(4)
false

julia> is_equal_to_sum_even(6)
false

julia> is_equal_to_sum_even(8)
true
```
"""
function is_equal_to_sum_even(n::Int)::Bool
    return n >= 8 && iseven(n)
end
