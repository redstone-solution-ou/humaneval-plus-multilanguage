"""
    circular_shift(x::Integer, shift::Integer) -> String

Circular shift the decimal digits of the integer `x`: shift the digits right by
`shift` places and return the result as a string.

If `shift` is greater than the number of digits, return the digits reversed.

Both arguments may be of any integer type, including `BigInt`.

# Examples
```jldoctest
julia> circular_shift(12, 1)
"21"

julia> circular_shift(12, 2)
"12"
```
"""
function circular_shift(x::Integer, shift::Integer)::String
    error("not implemented")
end
