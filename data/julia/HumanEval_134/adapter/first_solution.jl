"""
    check_if_last_char_is_a_letter(txt::AbstractString) -> Bool

Return `true` if the last character of `txt` is an alphabetical character
(`a`-`z` or `A`-`Z`) and is not a part of a word, and `false` otherwise.

Note: a "word" is a group of characters separated by spaces.

# Examples
```jldoctest
julia> check_if_last_char_is_a_letter("apple pie")
false

julia> check_if_last_char_is_a_letter("apple pi e")
true

julia> check_if_last_char_is_a_letter("apple pi e ")
false

julia> check_if_last_char_is_a_letter("")
false
```
"""
function check_if_last_char_is_a_letter(txt::AbstractString)::Bool
    group = last(split(txt, ' '))
    length(group) == 1 || return false
    c = first(group)
    return isascii(c) && isletter(c)
end
