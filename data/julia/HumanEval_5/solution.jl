"""
    intersperse(numbers::Vector{Int}, delimiter::Int) -> Vector{Int}

Return a new vector with `delimiter` inserted between every two consecutive
elements of `numbers`.

# Examples
```jldoctest
julia> intersperse(Int[], 4)
Int64[]

julia> intersperse([1, 2, 3], 4)
5-element Vector{Int64}:
 1
 4
 2
 4
 3
```
"""
function intersperse(numbers::Vector{Int}, delimiter::Int)::Vector{Int}
    result = Int[]
    sizehint!(result, max(0, 2 * length(numbers) - 1))
    for (i, x) in enumerate(numbers)
        i > 1 && push!(result, delimiter)
        push!(result, x)
    end
    return result
end
