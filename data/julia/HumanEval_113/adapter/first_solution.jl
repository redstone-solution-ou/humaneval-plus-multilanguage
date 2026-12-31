"""
    odd_count(strings::Vector{String}) -> Vector{String}

Given a vector of strings, where each string consists of only digits, return a
vector of strings of the same length.

Element `i` of the output is the sentence
`"the number of odd elements in the string i of the input."` in which every
letter `i` is replaced by the number of odd digits in the `i`-th string of the
input, except for the `i` in the word "string" and "input" etc. being replaced
in exactly the way that the examples show: the result always has the form
`"the number of odd elements Nn the strNng N of the Nnput."`, where `N` is the
number of odd digits.

# Examples

```jldoctest
julia> odd_count(["1234567"])
1-element Vector{String}:
 "the number of odd elements 4n the str4ng 4 of the 4nput."

julia> odd_count(["3", "11111111"])
2-element Vector{String}:
 "the number of odd elements 1n the str1ng 1 of the 1nput."
 "the number of odd elements 8n the str8ng 8 of the 8nput."
```
"""
function odd_count(strings::Vector{String})::Vector{String}
    return map(strings) do s
        n = count(in("13579"), s)
        "the number of odd elements $(n)n the str$(n)ng $(n) of the $(n)nput."
    end
end
