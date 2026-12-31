"""
    encode_cyclic(s::AbstractString) -> String

Return `s` encoded by cycling groups of three characters: `s` is split into
consecutive groups of three characters, and the first character of each group
moves to the end of that group. A last group with fewer than three characters
stays unchanged.
"""
function encode_cyclic(s::AbstractString)::String
    groups = Iterators.partition(collect(s), 3)
    return join(length(g) == 3 ? String([g[2], g[3], g[1]]) : String(collect(g)) for g in groups)
end

"""
    decode_cyclic(s::AbstractString) -> String

Take a string `s` that was encoded with [`encode_cyclic`](@ref) and return the
decoded string.

# Examples
```jldoctest
julia> decode_cyclic("uzfplzjfzcltmdly")
"fuzzplzjftcllmdy"

julia> decode_cyclic(encode_cyclic("abcde"))
"abcde"
```
"""
function decode_cyclic(s::AbstractString)::String
    chars = collect(s)
    for i in 1:3:(length(chars) - 2)
        chars[i], chars[i + 1], chars[i + 2] = chars[i + 2], chars[i], chars[i + 1]
    end
    return String(chars)
end
