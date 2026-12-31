"""
    triples_sum_to_zero(numbers::Vector{Int}) -> Bool

Return `true` if there are three elements at distinct positions in `numbers`
that sum to zero, and `false` otherwise.

# Examples
```jldoctest
julia> triples_sum_to_zero([1, 3, 5, 0])
false

julia> triples_sum_to_zero([1, 3, -2, 1])
true

julia> triples_sum_to_zero([1, 2, 3, 7])
false

julia> triples_sum_to_zero([2, 4, -5, 3, 9, 7])
true

julia> triples_sum_to_zero([1])
false
```
"""
function triples_sum_to_zero(numbers::Vector{Int})::Bool
    n = length(numbers)
    for i in 1:n, j in i+1:n, k in j+1:n
        if numbers[i] + numbers[j] + numbers[k] == 0
            return true
        end
    end
    return false
end
