"""
    cycpattern_check(a::AbstractString, b::AbstractString)::Bool

Return `true` if the word `b` or any of its rotations is a substring of the
word `a`, and `false` otherwise. The empty word is a substring of every word.

# Examples
```jldoctest
julia> cycpattern_check("abcd", "abd")
false

julia> cycpattern_check("hello", "ell")
true

julia> cycpattern_check("whassup", "psus")
false

julia> cycpattern_check("abab", "baa")
true

julia> cycpattern_check("efef", "eeff")
false

julia> cycpattern_check("himenss", "simen")
true
```
"""
function cycpattern_check(a::AbstractString, b::AbstractString)::Bool
    isempty(b) && return true
    chars = collect(Char, b)
    length(chars) > length(a) && return false
    return any(k -> occursin(String(circshift(chars, k)), a), 0:length(chars)-1)
end
