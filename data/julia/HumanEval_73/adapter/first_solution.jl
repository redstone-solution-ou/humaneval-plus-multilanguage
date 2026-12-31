"""
    smallest_change(arr::Vector{Int})::Int

Return the minimum number of elements of `arr` that need to be changed to make
the vector palindromic. A palindromic vector reads the same backwards and
forwards. In one change, you can change one element to any other element.

# Examples
```julia
julia> smallest_change([1, 2, 3, 5, 4, 7, 9, 6])
4

julia> smallest_change([1, 2, 3, 4, 3, 2, 2])
1

julia> smallest_change([1, 2, 3, 2, 1])
0
```
"""
function smallest_change(arr::Vector{Int})::Int
    n = length(arr)
    return count(i -> arr[i] != arr[n - i + 1], 1:(n ÷ 2))
end
