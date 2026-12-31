"""
    file_name_check(file_name::AbstractString)::String

Return `"Yes"` if `file_name` is a valid file name, and `"No"` otherwise.

A file name is valid if and only if all the following conditions are met:

- It contains at most three digits (`'0'` to `'9'`).
- It contains exactly one dot `'.'`.
- The substring before the dot is not empty, and it starts with a letter of the Latin
  alphabet (`'a'` to `'z'` and `'A'` to `'Z'`).
- The substring after the dot is one of `"txt"`, `"exe"` or `"dll"`.

The string may contain non-ASCII text. A character is a Unicode code point
(a `Char`), not a byte or a UTF-16 unit.

# Examples
```julia
julia> file_name_check("example.txt")
"Yes"

julia> file_name_check("1example.dll")  # the name should start with a letter of the Latin alphabet
"No"
```
"""
function file_name_check(file_name::AbstractString)::String
    count(c -> '0' <= c <= '9', file_name) <= 3 || return "No"
    parts = split(file_name, '.')
    length(parts) == 2 || return "No"
    stem, extension = parts
    isempty(stem) && return "No"
    initial = first(stem)
    ('a' <= initial <= 'z' || 'A' <= initial <= 'Z') || return "No"
    return extension in ("txt", "exe", "dll") ? "Yes" : "No"
end
