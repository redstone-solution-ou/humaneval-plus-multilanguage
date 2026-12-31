"""
    any_int(x::Real, y::Real, z::Real)::Bool

Return `true` if one of the three numbers is equal to the sum of the other two
and all three numbers are integers. Return `false` in all other cases.

A number counts as an integer only if its type is an integer type: `3` is an
integer, but the floating-point number `3.0` is not. The sums are the exact
mathematical sums, so they must not wrap around for large `Int` values.

# Examples
```jldoctest
julia> any_int(5, 2, 7)
true

julia> any_int(3, 2, 2)
false

julia> any_int(3, -2, 1)
true

julia> any_int(3.6, -2.2, 2)
false
```
"""
function any_int(x::Real, y::Real, z::Real)::Bool
    (x isa Integer && y isa Integer && z isa Integer) || return false
    a, b, c = big(x), big(y), big(z)
    return a + b == c || a + c == b || b + c == a
end
