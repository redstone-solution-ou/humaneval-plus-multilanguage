"""
    is_bored(s::AbstractString)::Int

Given a string of words, count the number of boredoms. A boredom is a sentence
that starts with the word "I". Sentences are delimited by '.', '?' or '!'.

The word "I" must be followed by a space to count. Whitespace right after a
delimiter is not part of the next sentence, but whitespace at the very beginning
of `s` is part of the first sentence.

# Examples
```jldoctest
julia> is_bored("Hello world")
0

julia> is_bored("The sky is blue. The sun is shining. I love this weather")
1
```
"""
function is_bored(s::AbstractString)::Int
    sentences = split(s, r"[.?!]\s*")
    return count(startswith("I "), sentences)
end
