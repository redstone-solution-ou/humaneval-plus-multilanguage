"""
    k_largest(arr::Vector{Int}, k::Int)::Vector{Int}

Return the `k` largest numbers of `arr` as a vector of length `k`, sorted in
ascending order. Repeated values in `arr` count separately.

# Examples
```jldoctest
julia> k_largest([-3, -4, 5], 3)
3-element Vector{Int64}:
 -4
 -3
  5

julia> k_largest([4, -4, 4], 2)
2-element Vector{Int64}:
 4
 4

julia> k_largest([-3, 2, 1, 2, -1, -2, 1], 1)
1-element Vector{Int64}:
 2
```

# Notes
- The length of `arr` is between 1 and 1000.
- The elements of `arr` are between -1000 and 1000.
- `0 <= k <= length(arr)`; the result is empty when `k` is 0.
"""
function k_largest(arr::Vector{Int}, k::Int)::Vector{Int}
    return sort(arr)[end-k+1:end]
end
