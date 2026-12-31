"""
    strlen(string::AbstractString)::Int

Return the length of the given string.

The length is the number of characters (Unicode code points) of the string,
not the number of its bytes or of its UTF-16 units.

# Examples
```jldoctest
julia> strlen("")
0

julia> strlen("abc")
3
```
"""
function strlen(string::AbstractString)::Int
    error("not implemented")
end
