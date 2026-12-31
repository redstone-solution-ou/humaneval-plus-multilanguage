"""
    is_bored(s::AbstractString)::Int

Given a string of words, count the number of boredoms. A boredom is a sentence
that starts with the word "I". Sentences are delimited by '.', '?' or '!'.

# Examples
```jldoctest
julia> is_bored("Hello world")
0

julia> is_bored("The sky is blue. The sun is shining. I love this weather")
1
```
"""
function is_bored(s::AbstractString)::Int
    error("not implemented")
end
