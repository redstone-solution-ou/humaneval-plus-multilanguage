"""
    string_xor(a::AbstractString, b::AbstractString)::String

Return the binary XOR of `a` and `b`, two strings of equal length that consist
only of the characters `'0'` and `'1'`. The result is also a string of `'0'`s
and `'1'`s.

# Examples
```jldoctest
julia> string_xor("010", "110")
"100"
```
"""
function string_xor(a::AbstractString, b::AbstractString)::String
    return join(x == y ? '0' : '1' for (x, y) in zip(a, b))
end
