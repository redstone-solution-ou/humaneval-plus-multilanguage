"""
    sort_array(array::Vector{Int}) -> Vector{Int}

Return a sorted copy of `array`, a vector of non-negative integers.

The copy is in ascending order if the sum of the first and the last element of
`array` is odd, and in descending order if that sum is even. An empty vector
gives an empty vector.

The given `array` must not be modified.

# Examples
```julia-repl
julia> sort_array(Int[])
Int64[]

julia> sort_array([5]) == [5]
true

julia> sort_array([2, 4, 3, 0, 1, 5]) == [0, 1, 2, 3, 4, 5]
true

julia> sort_array([2, 4, 3, 0, 1, 5, 6]) == [6, 5, 4, 3, 2, 1, 0]
true
```
"""
function sort_array(array::Vector{Int})::Vector{Int}
    error("not implemented")
end
