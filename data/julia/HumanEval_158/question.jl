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
    error("not implemented")
end
