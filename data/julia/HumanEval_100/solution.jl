"""
    make_a_pile(n::Int)::Vector{Int}

Given a positive integer `n`, make a pile of `n` levels of stones.

The first level has `n` stones. The number of stones in the next level is:
- the next odd number if `n` is odd.
- the next even number if `n` is even.

Return a vector with the number of stones in each level, where the element at
index `i` is the number of stones in level `i` (the first level is level 1).

# Examples
```jldoctest
julia> make_a_pile(3)
3-element Vector{Int64}:
 3
 5
 7
```
"""
function make_a_pile(n::Int)::Vector{Int}
    return [n + 2 * (i - 1) for i in 1:n]
end
