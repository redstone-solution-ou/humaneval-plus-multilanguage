"""
    add_elements(arr::Vector{Int}, k::Int) -> Int

Given a non-empty vector of integers `arr` and an integer `k`, return the sum of
the elements with at most two digits among the first `k` elements of `arr`.
The sign of a negative number does not count as a digit.

# Examples
```jldoctest
julia> add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4) # sum of 21 + 3
24
```

# Constraints
1. `1 <= length(arr) <= 100`
2. `1 <= k <= length(arr)`
"""
function add_elements(arr::Vector{Int}, k::Int)::Int
    return sum((x for x in first(arr, k) if -99 <= x <= 99); init=0)
end
