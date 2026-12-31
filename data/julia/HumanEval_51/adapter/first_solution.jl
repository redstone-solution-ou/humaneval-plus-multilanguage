"""
    remove_vowels(text::AbstractString)::String

Return `text` without its vowels (`a`, `e`, `i`, `o`, `u`, in lowercase or
uppercase). All other characters are kept, in their original order.

# Examples
```jldoctest
julia> remove_vowels("")
""

julia> remove_vowels("abcdef\\nghijklm")
"bcdf\\nghjklm"

julia> remove_vowels("abcdef")
"bcdf"

julia> remove_vowels("aaaaa")
""

julia> remove_vowels("aaBAA")
"B"

julia> remove_vowels("zbcd")
"zbcd"
```
"""
function remove_vowels(text::AbstractString)::String
    return filter(!in("aeiouAEIOU"), text)
end
