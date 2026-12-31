"""
    solve(n::Int)::String

Given a non-negative integer `n`, return the sum of its decimal digits, written
as a binary string.

# Constraints
- `0 ≤ n ≤ 10000`

# Examples
```jldoctest
julia> solve(1000)  # the sum of the digits is 1
"1"

julia> solve(150)  # the sum of the digits is 6
"110"

julia> solve(147)  # the sum of the digits is 12
"1100"
```
"""
function solve(n::Int)::String
    return string(sum(digits(n)); base = 2)
end
