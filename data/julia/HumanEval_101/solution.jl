"""
    words_string(s::AbstractString) -> Vector{String}

Split `s`, a string of words separated by commas or whitespace, into words and
return a vector of the words in order.

Consecutive separators count as one, and leading and trailing separators are
ignored, so the result never contains empty strings. If `s` contains no words,
return an empty vector.

# Examples
```jldoctest
julia> words_string("Hi, my name is John")
5-element Vector{String}:
 "Hi"
 "my"
 "name"
 "is"
 "John"

julia> words_string("One, two, three, four, five, six")
6-element Vector{String}:
 "One"
 "two"
 "three"
 "four"
 "five"
 "six"
```
"""
function words_string(s::AbstractString)::Vector{String}
    words = split(s, c -> c == ',' || isspace(c); keepempty=false)
    return String[String(word) for word in words]
end
