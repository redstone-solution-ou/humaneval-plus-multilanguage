"""
    same_chars(s0::AbstractString, s1::AbstractString) -> Bool

Check if two words have the same characters, that is, if the set of characters
of `s0` is equal to the set of characters of `s1`. The order of the characters
and the number of times that each one occurs do not matter.

# Examples
```jldoctest
julia> same_chars("eabcdzzzz", "dddzzzzzzzddeddabc")
true

julia> same_chars("abcd", "dddddddabc")
true

julia> same_chars("dddddddabc", "abcd")
true

julia> same_chars("eabcd", "dddddddabc")
false

julia> same_chars("abcd", "dddddddabce")
false

julia> same_chars("eabcdzzzz", "dddzzzzzzzddddabc")
false
```
"""
function same_chars(s0::AbstractString, s1::AbstractString)::Bool
    return Set(s0) == Set(s1)
end
