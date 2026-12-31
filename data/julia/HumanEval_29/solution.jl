"""
    filter_by_prefix(strings::Vector{String}, prefix::String) -> Vector{String}

Return the strings of `strings` that start with `prefix`, in their original order.

The strings can hold non-ASCII text. A character is a Unicode code point (a `Char`),
not a byte or a UTF-16 code unit.

# Examples
```jldoctest
julia> filter_by_prefix(String[], "a")
String[]

julia> filter_by_prefix(["abc", "bcd", "cde", "array"], "a")
2-element Vector{String}:
 "abc"
 "array"
```
"""
function filter_by_prefix(strings::Vector{String}, prefix::String)::Vector{String}
    return filter(s -> startswith(s, prefix), strings)
end
