"""
    generate_integers(a::Int, b::Int)::Vector{Int}

Given two positive integers `a` and `b`, return the even digits between `a`
and `b` (inclusive), in ascending order. The bounds may be given in either order.

# Examples
```julia-repl
julia> generate_integers(2, 8)
4-element Vector{Int64}:
 2
 4
 6
 8

julia> generate_integers(8, 2)
4-element Vector{Int64}:
 2
 4
 6
 8

julia> generate_integers(10, 14)
Int64[]
```
"""
function generate_integers(a::Int, b::Int)::Vector{Int}
    lo, hi = minmax(a, b)
    return [d for d in 2:2:8 if lo <= d <= hi]
end
