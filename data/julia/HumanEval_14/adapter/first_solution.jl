"""
    all_prefixes(string::AbstractString) -> Vector{String}

Return a vector of all the non-empty prefixes of `string`, from shortest to longest.

A character is a Unicode code point (a `Char`), not a byte or a UTF-16 unit: each
prefix is one code point longer than the previous one.

# Examples
```jldoctest
julia> all_prefixes("abc")
3-element Vector{String}:
 "a"
 "ab"
 "abc"
```
"""
function all_prefixes(string::AbstractString)::Vector{String}
    return String[String(SubString(string, 1, i)) for i in eachindex(string)]
end
