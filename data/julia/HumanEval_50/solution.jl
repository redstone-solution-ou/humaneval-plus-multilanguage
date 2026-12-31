"""
    encode_shift(s::AbstractString) -> String

Return `s` encoded by shifting every character by 5 in the alphabet.

A character is a Unicode code point, not a byte. Each character `ch` is replaced by
the lowercase letter at the 0-based alphabet position `mod(ch - 'a' + 5, 26)`, so the
result always consists of the letters `'a'` to `'z'`.
"""
function encode_shift(s::AbstractString)::String
    return map(ch -> 'a' + mod(ch - 'a' + 5, 26), s)
end

"""
    decode_shift(s::AbstractString) -> String

Take a string encoded with [`encode_shift`](@ref) and return the decoded string.

A character is a Unicode code point, not a byte or a UTF-16 unit. The backward shift
by 5 applies to every character of `s`, also to those outside `'a'` to `'z'` (for
example uppercase letters, spaces and non-ASCII characters): as in `encode_shift`, the
distance of the code point from `'a'` is shifted and then reduced modulo 26 to a
non-negative alphabet position. The result has one letter from `'a'` to `'z'` for each
character of `s`.

# Examples
```jldoctest
julia> decode_shift("clknfxdnox")
"xgfiasyijs"

julia> decode_shift(encode_shift("hello"))
"hello"
```
"""
function decode_shift(s::AbstractString)::String
    return map(ch -> 'a' + mod(ch - 'a' - 5, 26), s)
end
