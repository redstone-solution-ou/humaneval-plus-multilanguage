"""
    count_distinct_characters(s::AbstractString)::Int

Return the number of distinct characters in `s`, regardless of case.

A character is a Unicode code point (a `Char`), not a byte or a UTF-16 code unit;
`s` may contain non-ASCII text. Two characters are the same regardless of case when
their lowercase forms are equal.

# Examples
```jldoctest
julia> count_distinct_characters("xyzXYZ")
3

julia> count_distinct_characters("Jerry")
4
```
"""
function count_distinct_characters(s::AbstractString)::Int
    return length(Set(lowercase(s)))
end
