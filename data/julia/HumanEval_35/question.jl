"""
    max_element(l::AbstractVector{T})::T where {T<:Real}

Return the maximum element of the non-empty vector `l`.

# Examples
```jldoctest
julia> max_element([1, 2, 3])
3

julia> max_element([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])
123
```
"""
function max_element(l::AbstractVector{T})::T where {T<:Real}
    error("not implemented")
end
