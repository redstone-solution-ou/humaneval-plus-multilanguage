"""
    split_words(txt::AbstractString) -> Union{Vector{String}, Int}

Split a string of words, or count some of its letters:

- If `txt` contains whitespace, return the vector of the words of `txt`, split on
  whitespace.
- Otherwise, if `txt` contains a comma `','`, return the vector of the words of `txt`,
  split on commas.
- Otherwise, return the number of lower-case letters of `txt` with an odd position in the
  alphabet, where `'a'` has position 0, `'b'` has position 1, ..., `'z'` has position 25.

# Examples
```jldoctest
julia> split_words("Hello world!")
2-element Vector{String}:
 "Hello"
 "world!"

julia> split_words("Hello,world!")
2-element Vector{String}:
 "Hello"
 "world!"

julia> split_words("abcdef")
3
```
"""
function split_words(txt::AbstractString)::Union{Vector{String}, Int}
    if any(in(txt), (' ', '\n', '\r', '\t'))
        return String.(split(txt))
    elseif ',' in txt
        # A word is not empty: consecutive commas give no empty word.
        return String.(split(txt, ','; keepempty=false))
    else
        return count(c -> 'a' <= c <= 'z' && isodd(c - 'a'), txt)
    end
end
