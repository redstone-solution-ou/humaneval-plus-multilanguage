"""
    strange_sort_list(lst::Vector{Int})::Vector{Int}

Given a vector of integers, return a new vector with the same integers in
strange order.

Strange sorting is when you start with the minimum value, then take the maximum
of the remaining integers, then the minimum of the remaining integers, and so on.

# Examples
```julia
julia> strange_sort_list([1, 2, 3, 4]) == [1, 4, 2, 3]
true

julia> strange_sort_list([5, 5, 5, 5]) == [5, 5, 5, 5]
true

julia> strange_sort_list(Int[]) == Int[]
true
```
"""
function strange_sort_list(lst::Vector{Int})::Vector{Int}
    sorted = sort(lst)
    result = Int[]
    sizehint!(result, length(sorted))
    lo, hi = firstindex(sorted), lastindex(sorted)
    take_min = true
    while lo <= hi
        if take_min
            push!(result, sorted[lo])
            lo += 1
        else
            push!(result, sorted[hi])
            hi -= 1
        end
        take_min = !take_min
    end
    return result
end
