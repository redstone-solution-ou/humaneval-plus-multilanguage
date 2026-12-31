"""
    double_the_difference(numbers::AbstractVector{<:Real})::Int

Return the sum of the squares of the odd integers in `numbers`.

Ignore the numbers that are negative or not integers. Only values of an integer
type count as integers: a floating-point value is always ignored, even when its
fractional part is zero, such as `3.0`.

If `numbers` is empty, return 0.

# Examples
```jldoctest
julia> double_the_difference([1, 3, 2, 0])  # 1 + 9 + 0 + 0
10

julia> double_the_difference([-1, -2, 0])
0

julia> double_the_difference([9, -2])
81

julia> double_the_difference([0])
0

julia> double_the_difference(Real[3.0, 5])
25
```
"""
function double_the_difference(numbers::AbstractVector{<:Real})::Int
    total = 0
    for x in numbers
        if x isa Integer && x > 0 && isodd(x)
            total += Int(x)^2
        end
    end
    return total
end
