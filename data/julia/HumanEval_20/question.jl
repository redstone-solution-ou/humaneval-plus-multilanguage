"""
    find_closest_elements(numbers::Vector{Float64}) -> Tuple{Float64, Float64}

From a supplied vector of numbers (of length at least two), select and return the two
that are the closest to each other, in order (smaller number, larger number).

If several pairs are equally close, return the pair that comes first when the pairs of
positions `(i, j)` with `i < j` are visited in lexicographic order.

# Examples
```julia-repl
julia> find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
(2.0, 2.2)

julia> find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
(2.0, 2.0)
```
"""
function find_closest_elements(numbers::Vector{Float64})::Tuple{Float64, Float64}
    error("not implemented")
end
