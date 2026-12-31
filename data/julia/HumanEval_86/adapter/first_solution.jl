"""
    anti_shuffle(s::AbstractString) -> String

Return an ordered version of the string `s`.

In the ordered version, every word (words are separated by spaces) is replaced
by a new word whose characters are arranged in ascending order of their
character code (ASCII value).

The order of the words and the blank spaces of the sentence are kept.

# Examples
```jldoctest
julia> anti_shuffle("Hi")
"Hi"

julia> anti_shuffle("hello")
"ehllo"

julia> anti_shuffle("Hello World!!!")
"Hello !!!Wdlor"
```
"""
function anti_shuffle(s::AbstractString)::String
    words = split(s, ' '; keepempty=true)
    return join((join(sort!(collect(word))) for word in words), ' ')
end
