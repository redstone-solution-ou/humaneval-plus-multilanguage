"""
    largest_smallest_integers(lst::Vector{Int}) -> Tuple{Union{Int,Nothing},Union{Int,Nothing}}

Return a tuple `(a, b)`, where `a` is the largest of the negative integers and
`b` is the smallest of the positive integers in `lst`.
If there are no negative or no positive integers, return `nothing` in the
corresponding position.

# Examples
```julia
julia> largest_smallest_integers([2, 4, 1, 3, 5, 7])
(nothing, 1)

julia> largest_smallest_integers(Int[])
(nothing, nothing)

julia> largest_smallest_integers([0])
(nothing, nothing)
```
"""
function largest_smallest_integers(lst::Vector{Int})::Tuple{Union{Int,Nothing},Union{Int,Nothing}}
    negatives = filter(<(0), lst)
    positives = filter(>(0), lst)
    a = isempty(negatives) ? nothing : maximum(negatives)
    b = isempty(positives) ? nothing : minimum(positives)
    return (a, b)
end
