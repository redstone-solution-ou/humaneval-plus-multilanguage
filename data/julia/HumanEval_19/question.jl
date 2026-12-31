"""
    sort_numbers(numbers::AbstractString)::String

Sort a space-delimited string of number words from smallest to largest.

The valid words are `"zero"`, `"one"`, `"two"`, `"three"`, `"four"`, `"five"`,
`"six"`, `"seven"`, `"eight"` and `"nine"`. Return the sorted words as a string,
separated by single spaces.

# Examples
```jldoctest
julia> sort_numbers("three one five")
"one three five"
```
"""
function sort_numbers(numbers::AbstractString)::String
    error("not implemented")
end
