"""
    prod_signs(arr::Vector{Int})::Union{Int,Nothing}

Return the sum of the magnitudes of the integers in `arr`, multiplied by the
product of the signs of all its elements, where each sign is represented by
`1`, `-1` or `0`.

Return `nothing` if `arr` is empty.

# Examples
```jldoctest
julia> prod_signs([1, 2, 2, -4])
-9

julia> prod_signs([0, 1])
0

julia> prod_signs(Int[]) === nothing
true
```
"""
function prod_signs(arr::Vector{Int})::Union{Int,Nothing}
    isempty(arr) && return nothing
    return sum(abs, arr) * prod(sign, arr)
end
