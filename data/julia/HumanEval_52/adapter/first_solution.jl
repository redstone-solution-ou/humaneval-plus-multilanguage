"""
    below_threshold(numbers::AbstractVector{<:Real}, threshold::Real) -> Bool

Return `true` if all elements of `numbers` are strictly below `threshold`, and
`false` otherwise.

# Examples
```jldoctest
julia> below_threshold([1, 2, 4, 10], 100)
true

julia> below_threshold([1, 20, 4, 10], 5)
false
```
"""
function below_threshold(numbers::AbstractVector{<:Real}, threshold::Real)::Bool
    return all(<(threshold), numbers)
end
