"""
    longest(strings::Vector{String}) -> Union{String,Nothing}

Return the longest string in `strings`. If several strings share the greatest
length, return the first of them. Return `nothing` if `strings` is empty.

The strings may contain non-ASCII text. The length of a string is its number of
characters (`Char`, Unicode code points), not its number of bytes or UTF-16 units.

# Examples
```jldoctest
julia> longest(String[]) === nothing
true

julia> longest(["a", "b", "c"])
"a"

julia> longest(["a", "bb", "ccc"])
"ccc"
```
"""
function longest(strings::Vector{String})::Union{String,Nothing}
    error("not implemented")
end
