"""
    count_upper(s::AbstractString)::Int

Given a string `s`, count the uppercase vowels (`A`, `E`, `I`, `O`, `U`) at even
offsets from the start of the string. Offsets are counted in characters, and the first
character has offset 0, so these are the 1st, 3rd, 5th, ... characters of `s`.

# Examples
```jldoctest
julia> count_upper("aBCdEf")
1

julia> count_upper("abcdefg")
0

julia> count_upper("dBBE")
0
```
"""
function count_upper(s::AbstractString)::Int
    # `enumerate` counts characters from 1, so even offsets are odd positions.
    return count(((i, c),) -> isodd(i) && c in "AEIOU", enumerate(s))
end
