"""
    sum_squares(lst::AbstractVector{<:Real}) -> Int

Round each number in `lst` up to the nearest integer (ceiling), then return the
sum of the squares of the rounded numbers. Return `0` for an empty vector.

# Examples
```jldoctest
julia> sum_squares([1, 2, 3])
14

julia> sum_squares([1, 4, 9])
98

julia> sum_squares([1, 3, 5, 7])
84

julia> sum_squares([1.4, 4.2, 0])
29

julia> sum_squares([-2.4, 1, 1])
6
```
"""
function sum_squares(lst::AbstractVector{<:Real})::Int
    return sum(x -> ceil(Int, x)^2, lst; init=0)
end
