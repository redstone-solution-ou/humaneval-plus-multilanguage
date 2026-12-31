"""
    filter_integers(values::AbstractVector) -> Vector{Integer}

Return the integers in `values`, a vector whose elements can be of any type, in
their original order.

Integers of any size count (for example `Int` and `BigInt`). `Bool` values do not
count as integers, and neither do floats such as `2.0`. Integers inside nested
collections are ignored.

# Examples
```jldoctest
julia> filter_integers(["a", 3.14, 5])
1-element Vector{Integer}:
 5

julia> filter_integers([1, 2, 3, "abc", Dict(), []])
3-element Vector{Integer}:
 1
 2
 3
```
"""
function filter_integers(values::AbstractVector)::Vector{Integer}
    return Integer[x for x in values if x isa Integer && !(x isa Bool)]
end
