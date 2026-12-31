"""
    unique_digits(x::Vector{Int})::Vector{Int}

Given a vector `x` of positive integers, return a sorted vector of all
elements that do not have any even digit.

Note: the returned vector should be sorted in increasing order.

# Examples
```jldoctest
julia> unique_digits([15, 33, 1422, 1])
3-element Vector{Int64}:
  1
 15
 33

julia> unique_digits([152, 323, 1422, 10])
Int64[]
```
"""
function unique_digits(x::Vector{Int})::Vector{Int}
    return sort(filter(n -> all(isodd, digits(n)), x))
end
