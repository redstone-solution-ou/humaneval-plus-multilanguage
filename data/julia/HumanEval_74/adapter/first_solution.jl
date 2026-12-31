"""
    total_match(lst1::Vector{String}, lst2::Vector{String})::Vector{String}

Return whichever of the two lists of strings has the smaller total number of
characters, summed over all the strings of the list.

If the two lists have the same total number of characters, return the first list.

A character is a Unicode code point (a `Char`), not a byte or a UTF-16 code unit.

# Examples
```julia
julia> total_match(String[], String[])
String[]

julia> total_match(["hi", "admin"], ["hI", "Hi"])
2-element Vector{String}:
 "hI"
 "Hi"

julia> total_match(["hi", "admin"], ["hi", "hi", "admin", "project"])
2-element Vector{String}:
 "hi"
 "admin"

julia> total_match(["hi", "admin"], ["hI", "hi", "hi"])
3-element Vector{String}:
 "hI"
 "hi"
 "hi"

julia> total_match(["4"], ["1", "2", "3", "4", "5"])
1-element Vector{String}:
 "4"
```
"""
function total_match(lst1::Vector{String}, lst2::Vector{String})::Vector{String}
    total1 = sum(length, lst1; init=0)
    total2 = sum(length, lst2; init=0)
    return total1 <= total2 ? lst1 : lst2
end
