"""
    sorted_unique(xs::AbstractVector{T}) -> Vector{T}

Return the unique elements of `xs`, sorted in ascending order. Elements that are
equal according to `==` count as the same element. `xs` is not modified.

# Examples
```jldoctest
julia> sorted_unique([5, 3, 5, 2, 3, 3, 9, 0, 123])
6-element Vector{Int64}:
   0
   2
   3
   5
   9
 123
```
"""
function sorted_unique(xs::AbstractVector{T})::Vector{T} where {T}
    result = T[]
    for x in sort(xs)
        if isempty(result) || x != last(result)
            push!(result, x)
        end
    end
    return result
end
