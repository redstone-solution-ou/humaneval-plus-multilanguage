"""
    next_smallest(numbers::Vector{Int}) -> Union{Int,Nothing}

Return the second smallest distinct element of `numbers`, or `nothing` if there
is no such element.

# Examples
```jldoctest
julia> next_smallest([1, 2, 3, 4, 5])
2

julia> next_smallest([5, 1, 4, 3, 2])
2

julia> next_smallest(Int[]) === nothing
true

julia> next_smallest([1, 1]) === nothing
true
```
"""
function next_smallest(numbers::Vector{Int})::Union{Int,Nothing}
    distinct = sort!(unique(numbers))
    return length(distinct) < 2 ? nothing : distinct[2]
end
