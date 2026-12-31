"""
    sort_array(arr::Vector{Int})::Vector{Int}

Return a new vector with the integers of `arr` sorted in ascending order of the
number of ones in their binary representation. Integers with the same number of
ones are sorted in ascending order of their value.

For a negative integer, count the ones in the binary representation of its
absolute value (for example, `-5` has two ones, because `5` is `101` in binary).

# Examples
```jldoctest
julia> sort_array([1, 5, 2, 3, 4]) == [1, 2, 4, 3, 5]
true

julia> sort_array([-2, -3, -4, -5, -6]) == [-4, -2, -6, -5, -3]
true

julia> sort_array([1, 0, 2, 3, 4]) == [0, 1, 2, 4, 3]
true
```
"""
function sort_array(arr::Vector{Int})::Vector{Int}
    return sort(arr; by = x -> (count_ones(abs(x)), x))
end
