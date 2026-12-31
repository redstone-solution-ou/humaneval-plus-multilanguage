"""
    min_subarray_sum(nums::Vector{Int})::Int

Return the minimum sum of any non-empty contiguous subarray of the integer
vector `nums`.

# Examples
```julia-repl
julia> min_subarray_sum([2, 3, 4, 1, 2, 4])
1

julia> min_subarray_sum([-1, -2, -3])
-6
```
"""
function min_subarray_sum(nums::Vector{Int})::Int
    best = current = first(nums)
    for x in Iterators.drop(nums, 1)
        current = min(x, current + x)
        best = min(best, current)
    end
    return best
end
