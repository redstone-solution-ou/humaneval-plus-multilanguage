const ROMAN_NUMERALS = [
    (1000, "m"),
    (900, "cm"),
    (500, "d"),
    (400, "cd"),
    (100, "c"),
    (90, "xc"),
    (50, "l"),
    (40, "xl"),
    (10, "x"),
    (9, "ix"),
    (5, "v"),
    (4, "iv"),
    (1, "i"),
]

"""
    int_to_mini_roman(number::Int) -> String

Return the Roman numeral equivalent of the positive integer `number` as a
lowercase string.

Restrictions: `1 <= number <= 1000`

# Examples
```jldoctest
julia> int_to_mini_roman(19)
"xix"

julia> int_to_mini_roman(152)
"clii"

julia> int_to_mini_roman(426)
"cdxxvi"
```
"""
function int_to_mini_roman(number::Int)::String
    io = IOBuffer()
    remaining = number
    for (value, numeral) in ROMAN_NUMERALS
        count, remaining = divrem(remaining, value)
        print(io, numeral^count)
    end
    return String(take!(io))
end
