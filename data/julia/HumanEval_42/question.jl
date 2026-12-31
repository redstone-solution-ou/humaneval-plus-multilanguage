"""
    incr_list(l::Vector{T})::Vector{T} where {T<:Real}

Return a vector with the elements of `l` incremented by 1.

The elements are integers (`Int`) or floating-point numbers (`Float64`), and the
result has the same element type as `l`.

# Examples
```julia-repl
julia> incr_list([1, 2, 3])
3-element Vector{Int64}:
 2
 3
 4

julia> incr_list([5, 3, 5, 2, 3, 3, 9, 0, 123]) == [6, 4, 6, 3, 4, 4, 10, 1, 124]
true
```
"""
function incr_list(l::Vector{T})::Vector{T} where {T<:Real}
    error("not implemented")
end
