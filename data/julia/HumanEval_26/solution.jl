"""
    remove_duplicates(numbers::Vector{Int})::Vector{Int}

From a vector of integers, remove all elements that occur more than once.
Keep the order of the elements left the same as in the input.

# Examples
```jldoctest
julia> remove_duplicates([1, 2, 3, 2, 4])
3-element Vector{Int64}:
 1
 3
 4
```
"""
function remove_duplicates(numbers::Vector{Int})::Vector{Int}
    counts = Dict{Int,Int}()
    for n in numbers
        counts[n] = get(counts, n, 0) + 1
    end
    return filter(n -> counts[n] == 1, numbers)
end
