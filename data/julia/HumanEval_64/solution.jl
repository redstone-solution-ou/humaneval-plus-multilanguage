"""
    vowels_count(s::AbstractString) -> Int

Return the number of vowels in `s`, a string that represents a word.

The vowels are 'a', 'e', 'i', 'o' and 'u', in lower or upper case. Here, 'y' is
also a vowel, but only when it is at the end of the given word.

# Examples
```jldoctest
julia> vowels_count("abcde")
2

julia> vowels_count("ACEDY")
3
```
"""
function vowels_count(s::AbstractString)::Int
    n = count(c -> c in "aeiouAEIOU", s)
    return n + endswith(s, ('y', 'Y'))
end
