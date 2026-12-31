"""
    split_words(txt::AbstractString) -> Union{Vector{String}, Int}

Split a string of words, or count some of its letters:

- If `txt` contains a space `' '`, return the vector of the words of `txt`, split on
  whitespace. Commas stay part of the words.
- Otherwise, if `txt` contains a comma `','`, return the vector of the words of `txt`,
  split on commas (and on any other whitespace, such as tabs or newlines).
- Otherwise, return the number of lower-case letters of `txt` with an odd position in the
  alphabet, where `'a'` has position 0, `'b'` has position 1, ..., `'z'` has position 25.

The vector never contains empty words: consecutive, leading and trailing separators are
ignored.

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
    if ' ' in txt
        return String.(split(txt))
    elseif ',' in txt
        return String.(split(txt, c -> c == ',' || isspace(c); keepempty=false))
    else
        return count(c -> 'a' <= c <= 'z' && isodd(c - 'a'), txt)
    end
end
