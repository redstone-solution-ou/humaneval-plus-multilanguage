"""
    filter_by_substring(strings::Vector{String}, substring::String) -> Vector{String}

Filter a vector of strings, keeping only the ones that contain the given substring.
The order of the strings is preserved.

# Examples
```jldoctest
julia> filter_by_substring(String[], "a")
String[]

julia> filter_by_substring(["abc", "bacd", "cde", "array"], "a")
3-element Vector{String}:
 "abc"
 "bacd"
 "array"
```
"""
function filter_by_substring(strings::Vector{String}, substring::String)::Vector{String}
    return filter(s -> occursin(substring, s), strings)
end
