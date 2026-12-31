"""
    can_arrange(arr::Vector{<:Real})::Int

Return the largest index of an element of `arr` that is not greater than or
equal to the element immediately preceding it. If no such element exists,
return `-1`. The given vector does not contain duplicate values.

The returned index is zero-based: the first element of `arr` has index 0, the
second has index 1, and so on.

# Examples
```julia
julia> can_arrange([1, 2, 4, 3, 5])
3

julia> can_arrange([1, 2, 3])
-1
```
"""
function can_arrange(arr::Vector{<:Real})::Int
    for i in length(arr):-1:2
        if arr[i] < arr[i - 1]
            return i - 1  # zero-based index of arr[i]
        end
    end
    return -1
end
