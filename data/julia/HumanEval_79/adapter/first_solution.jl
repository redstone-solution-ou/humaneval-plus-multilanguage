"""
    decimal_to_binary(decimal::BigInt)::String

Convert the non-negative integer `decimal` to binary format.

Return a string in which each character represents a binary digit, `'0'` or `'1'`.
The string has the extra characters `"db"` at the beginning and at the end.
The extra characters are there to help with the format.

# Examples
```jldoctest
julia> decimal_to_binary(big(15))
"db1111db"

julia> decimal_to_binary(big(32))
"db100000db"
```
"""
function decimal_to_binary(decimal::BigInt)::String
    return "db" * string(decimal; base = 2) * "db"
end
