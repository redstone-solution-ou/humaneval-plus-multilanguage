"""
    iscube(a::Integer) -> Bool

Return `true` if the integer `a` is the cube of some integer, and `false` otherwise.

The input is always valid. It can be negative, and it can be a `BigInt` that does not
fit in an `Int64`.

# Examples
```jldoctest
julia> iscube(1)
true

julia> iscube(2)
false

julia> iscube(-1)
true

julia> iscube(64)
true

julia> iscube(0)
true

julia> iscube(180)
false
```
"""
function iscube(a::Integer)::Bool
    error("not implemented")
end
