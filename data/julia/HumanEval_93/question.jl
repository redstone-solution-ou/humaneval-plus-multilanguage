"""
    encode(message::AbstractString)::String

Encode `message` by swapping the case of all letters and replacing every vowel
with the letter that appears 2 places ahead of that vowel in the English
alphabet.

Assume that the message contains only letters (and spaces, which are left
unchanged).

# Examples
```jldoctest
julia> encode("test")
"TGST"

julia> encode("This is a message")
"tHKS KS C MGSSCGG"
```
"""
function encode(message::AbstractString)::String
    error("not implemented")
end
