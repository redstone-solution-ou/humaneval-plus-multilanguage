"""
    add(lst::Vector{Int})::Int

Given a non-empty vector of integers `lst`, return the sum of the even elements
that are at the even positions of the vector (the 2nd, 4th, 6th, ... elements,
that is, the Julia indices 2, 4, 6, ...). Return `0` if there are no such elements.

# Examples
```jldoctest
julia> add([4, 2, 6, 7])
2
```
"""
function add(lst::Vector{Int})::Int
    return sum(x for x in @view(lst[2:2:end]) if iseven(x); init=0)
end
