const NUMBER_VALUES = Dict(
    "zero" => 0,
    "one" => 1,
    "two" => 2,
    "three" => 3,
    "four" => 4,
    "five" => 5,
    "six" => 6,
    "seven" => 7,
    "eight" => 8,
    "nine" => 9,
)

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
    words = split(numbers)
    return join(sort(words; by = word -> NUMBER_VALUES[word]), " ")
end
