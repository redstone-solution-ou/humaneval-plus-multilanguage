"""
    digit_sum(s::AbstractString) -> Int

Return the sum of the ASCII codes of the uppercase characters of `s`.
All other characters are ignored, and the sum is `0` when `s` has no
uppercase characters.

# Examples
```jldoctest
julia> digit_sum("")
0

julia> digit_sum("abAB")
131

julia> digit_sum("abcCd")
67

julia> digit_sum("helloE")
69

julia> digit_sum("woArBld")
131

julia> digit_sum("aAaaaXa")
153
```
"""
function digit_sum(s::AbstractString)::Int
    return sum(Int, Iterators.filter(isuppercase, s); init=0)
end
