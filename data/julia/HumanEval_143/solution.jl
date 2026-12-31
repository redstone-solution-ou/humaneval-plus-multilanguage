function is_prime(n::Int)::Bool
    n < 2 && return false
    d = 2
    while d * d <= n
        n % d == 0 && return false
        d += 1
    end
    return true
end

"""
    words_in_sentence(sentence::AbstractString)::String

Given a string `sentence` made of words separated by a space, return a string
that contains the words of the original sentence whose lengths are prime numbers,
separated by a single space. The words in the new string keep the order that they
have in the original one. If no word has a prime length, return an empty string.

# Constraints
- `1 <= length(sentence) <= 100`
- `sentence` contains only letters and spaces

# Examples
```jldoctest
julia> words_in_sentence("This is a test")
"is"

julia> words_in_sentence("lets go for swimming")
"go for"
```
"""
function words_in_sentence(sentence::AbstractString)::String
    return join([word for word in split(sentence) if is_prime(length(word))], " ")
end
