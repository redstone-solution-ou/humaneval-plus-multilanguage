"""
    select_words(s::AbstractString, n::Integer) -> Vector{String}

Return all the words of the string `s` that contain exactly `n` consonants, in
the order in which they appear in `s`. `n` is a natural number.

If `s` is empty, return an empty vector.

You may assume that `s` contains only letters and spaces.

# Examples
```jldoctest
julia> select_words("Mary had a little lamb", 4)
1-element Vector{String}:
 "little"

julia> select_words("Mary had a little lamb", 3)
2-element Vector{String}:
 "Mary"
 "lamb"

julia> select_words("simple white space", 2)
String[]

julia> select_words("Hello world", 4)
1-element Vector{String}:
 "world"

julia> select_words("Uncle sam", 3)
1-element Vector{String}:
 "Uncle"
```
"""
function select_words(s::AbstractString, n::Integer)::Vector{String}
    return String[word for word in split(s) if count(!in("aeiouAEIOU"), word) == n]
end
