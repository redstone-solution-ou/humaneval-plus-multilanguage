# Swap the case of one character. Characters that are not letters, and letters
# without case, stay as they are.
function swap_case(c::AbstractChar)
    isletter(c) || return string(c)
    c == 'ß' && return "SS"
    isuppercase(c) && return string(lowercase(c))
    islowercase(c) && return string(uppercase(c))
    return string(c)
end

"""
    solve(s::AbstractString)::String

Swap the case of each letter of `s`: a lowercase letter becomes uppercase, and
an uppercase letter becomes lowercase. All other characters stay as they are.
If `s` contains no letters, return `s` reversed instead.

The string can hold non-ASCII text. A character is a Unicode code point (a
`Char`), not a byte or a UTF-16 unit, and the reversal is by code point. A
letter is any Unicode letter, with or without case: a letter without case, such
as `'中'`, stays as it is, but it counts as a letter, so the string is not
reversed. The uppercase of `'ß'` is `"SS"`.

# Examples
```jldoctest
julia> solve("1234")
"4321"

julia> solve("ab")
"AB"

julia> solve("#a@C")
"#A@c"
```
"""
function solve(s::AbstractString)::String
    any(isletter, s) || return reverse(s)
    return join(swap_case(c) for c in s)
end
