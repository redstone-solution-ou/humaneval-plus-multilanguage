"""
    find_max(words::Vector{String})::String

Return the word of `words` with the maximum number of unique characters.
The vector contains different words. If several words have the maximum number
of unique characters, return the one that comes first in lexicographical order.

# Examples
```julia
find_max(["name", "of", "string"]) == "string"
find_max(["name", "enam", "game"]) == "enam"
find_max(["aaaaaaa", "bb", "cc"]) == "aaaaaaa"
```
"""
function find_max(words::Vector{String})::String
    best = ""
    best_count = -1
    for word in words
        count = length(Set(word))
        if count > best_count || (count == best_count && word < best)
            best = word
            best_count = count
        end
    end
    return best
end
