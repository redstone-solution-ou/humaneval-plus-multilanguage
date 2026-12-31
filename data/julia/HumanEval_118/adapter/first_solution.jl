is_vowel(c::AbstractChar) = c in "aeiouAEIOU"

"""
    get_closest_vowel(word::AbstractString)::String

Return the vowel closest to the right end of `word` that stands directly between
two consonants (case sensitive).

Vowels at the beginning and at the end of the word do not count. Return the empty
string if no vowel meets the above condition.

You may assume that `word` contains English letters only.

# Examples
```julia
julia> get_closest_vowel("yogurt")
"u"

julia> get_closest_vowel("FULL")
"U"

julia> get_closest_vowel("quick")
""

julia> get_closest_vowel("ab")
""
```
"""
function get_closest_vowel(word::AbstractString)::String
    chars = collect(word)
    for i in (length(chars) - 1):-1:2
        if is_vowel(chars[i]) && !is_vowel(chars[i - 1]) && !is_vowel(chars[i + 1])
            return string(chars[i])
        end
    end
    return ""
end
