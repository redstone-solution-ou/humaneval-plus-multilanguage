"""
    rescale_to_unit(numbers::Vector{Float64})::Vector{Float64}

Given a vector of numbers (of at least two elements), apply a linear transform to that
vector, such that the smallest number becomes 0 and the largest becomes 1.

# Examples
```jldoctest
julia> rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0])
5-element Vector{Float64}:
 0.0
 0.25
 0.5
 0.75
 1.0
```
"""
function rescale_to_unit(numbers::Vector{Float64})::Vector{Float64}
    lo, hi = extrema(numbers)
    return (numbers .- lo) ./ (hi - lo)
end
