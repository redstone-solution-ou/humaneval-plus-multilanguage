"""
    concatenate(strings::Vector{String}) -> String

Concatenate a vector of strings into a single string, in order and without a
separator.

The strings may hold non-ASCII text. A character is a Unicode code point (a
`Char`), not a byte or a UTF-16 unit, and every character is kept unchanged.

# Examples
```julia-repl
julia> concatenate(String[])
""

julia> concatenate(["a", "b", "c"])
"abc"
```
"""
function concatenate(strings::Vector{String})::String
    error("not implemented")
end
