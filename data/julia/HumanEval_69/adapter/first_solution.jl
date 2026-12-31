"""
    search(numbers::Vector{Int})::Int

Given a non-empty vector of positive integers, return the greatest integer that is
greater than zero and whose frequency is greater than or equal to its own value.
The frequency of an integer is the number of times it appears in the vector.
If no such integer exists, return `-1`.

# Examples
```jldoctest
julia> search([4, 1, 2, 2, 3, 1])
2

julia> search([1, 2, 2, 3, 3, 3, 4, 4, 4])
3

julia> search([5, 5, 4, 4, 4])
-1
```
"""
function search(numbers::Vector{Int})::Int
    counts = Dict{Int,Int}()
    for n in numbers
        counts[n] = get(counts, n, 0) + 1
    end
    best = -1
    for (value, count) in counts
        if value > 0 && count >= value
            best = max(best, value)
        end
    end
    return best
end
