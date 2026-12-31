"""
    special_filter(nums::Vector{Int})::Int

Return the number of elements of `nums` that are greater than 10 and whose
first and last digits are both odd (1, 3, 5, 7, 9).

# Examples
```jldoctest
julia> special_filter([15, -73, 14, -15])
1

julia> special_filter([33, -2, -3, 45, 21, 109])
2
```
"""
function special_filter(nums::Vector{Int})::Int
    return count(nums) do n
        n > 10 && isodd(n) && isodd(last(digits(n)))
    end
end
