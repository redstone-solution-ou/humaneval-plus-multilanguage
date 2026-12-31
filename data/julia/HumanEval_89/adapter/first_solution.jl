"""
    encrypt(s::AbstractString)::String

Return `s` encrypted by rotating the alphabet: each lowercase letter `'a'` to `'z'`
is shifted down the alphabet by two multiplied by two places, wrapping around from
`'z'` to `'a'`. All other characters are left unchanged.

# Examples
```jldoctest
julia> encrypt("hi")
"lm"

julia> encrypt("asdfghjkl")
"ewhjklnop"

julia> encrypt("gf")
"kj"

julia> encrypt("et")
"ix"
```
"""
function encrypt(s::AbstractString)::String
    return map(c -> 'a' <= c <= 'z' ? 'a' + (c - 'a' + 4) % 26 : c, s)
end
