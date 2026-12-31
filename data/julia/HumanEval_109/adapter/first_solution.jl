"""
    move_one_ball(arr::Vector{Int})::Bool

We have an array `arr` of `N` integers `arr[1], arr[2], ..., arr[N]`. The numbers
in the array are randomly ordered. Determine if it is possible to get an array
sorted in non-decreasing order by performing the following operation on the given
array:

    You are allowed to perform the right shift operation any number of times.

One right shift operation means shifting all elements of the array by one position
in the right direction. The last element of the array is moved to the starting
position in the array, i.e. index 1.

Return `true` if it is possible to obtain the sorted array by performing the above
operation, and `false` otherwise. If the given array is empty, return `true`.

Note: the given array is guaranteed to have unique elements.

# Examples

```julia-repl
julia> move_one_ball([3, 4, 5, 1, 2])
true

julia> move_one_ball([3, 5, 4, 1, 2])
false
```

In the first example, non-decreasing order can be achieved by performing 2 right
shift operations. In the second example, it is not possible to get non-decreasing
order by performing any number of right shift operations.
"""
function move_one_ball(arr::Vector{Int})::Bool
    n = length(arr)
    # A rotation of a sorted array has at most one descent, seen as a cycle.
    descents = count(i -> arr[i] > arr[mod1(i + 1, n)], eachindex(arr))
    return descents <= 1
end
