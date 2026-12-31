"""
    rolling_max(numbers::Vector{Int}) -> Vector{Int}

Return a vector of the same length as `numbers` whose `i`-th element is the
maximum of the first `i` elements of `numbers`. The result is empty when
`numbers` is empty.

# Examples
```jldoctest
julia> rolling_max([1, 2, 3, 2, 3, 4, 2])
7-element Vector{Int64}:
 1
 2
 3
 3
 3
 4
 4
```
"""
function rolling_max(numbers::Vector{Int})::Vector{Int}
    return accumulate(max, numbers)
end
