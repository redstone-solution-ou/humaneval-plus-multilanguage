const DIGIT_NAMES = ["One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"]

"""
    by_length(arr::AbstractVector{<:Integer}) -> Vector{String}

Given a vector of integers, keep the integers that are between 1 and 9 inclusive,
sort them, reverse the resulting vector, and then replace each digit by its
corresponding name from "One", "Two", "Three", "Four", "Five", "Six", "Seven",
"Eight", "Nine".

Any integer outside the range 1 to 9 is ignored. If the vector is empty, return
an empty vector.

# Examples
```jldoctest
julia> by_length([2, 1, 1, 4, 5, 8, 2, 3])
8-element Vector{String}:
 "Eight"
 "Five"
 "Four"
 "Three"
 "Two"
 "Two"
 "One"
 "One"

julia> by_length(Int[])
String[]

julia> by_length([1, -1, 55])
1-element Vector{String}:
 "One"
```
"""
function by_length(arr::AbstractVector{<:Integer})::Vector{String}
    digits_only = filter(x -> 1 <= x <= 9, arr)
    return String[DIGIT_NAMES[d] for d in sort(digits_only; rev=true)]
end
