"""
    is_bored(s::AbstractString)::Int

Given a string of words, count the number of boredoms. A boredom is a sentence
that starts with the word "I". Sentences are delimited by '.', '?' or '!'.

The word "I" must be followed by a space to count. Whitespace at the beginning
and at the end of a sentence is not part of it: this holds for the first sentence
of `s` too.

# Examples
```jldoctest
julia> is_bored("Hello world")
0

julia> is_bored("The sky is blue. The sun is shining. I love this weather")
1
```
"""
function is_bored(s::AbstractString)::Int
    sentences = split(s, r"[.?!]")
    return count(sentence -> startswith(strip(sentence), "I "), sentences)
end
