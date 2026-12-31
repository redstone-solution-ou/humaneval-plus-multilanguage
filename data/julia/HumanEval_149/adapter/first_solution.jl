"""
    sorted_list_sum(words::Vector{String})::Vector{String}

Remove the strings of odd length from `words` and return the remaining strings
in sorted order.

The result is in ascending order of string length, and strings of the same
length are in alphabetical order. The length of a string is its number of
characters. `words` may contain duplicates, which are kept in the result.
The input vector is not modified.

# Examples
```jldoctest
julia> sorted_list_sum(["aa", "a", "aaa"])
1-element Vector{String}:
 "aa"

julia> sorted_list_sum(["ab", "a", "aaa", "cd"])
2-element Vector{String}:
 "ab"
 "cd"
```
"""
function sorted_list_sum(words::Vector{String})::Vector{String}
    even_words = filter(word -> iseven(length(word)), words)
    return sort!(even_words; by = word -> (length(word), word))
end
