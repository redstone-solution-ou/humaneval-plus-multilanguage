"""
    median(l::AbstractVector{<:Real}) -> Float64

Return the median of the elements of the non-empty vector `l`. When `l` has an
even number of elements, the median is the mean of the two middle elements in
sorted order. The input vector is not modified.

# Examples
```jldoctest
julia> median([3, 1, 2, 4, 5])
3.0

julia> median([-10, 4, 6, 1000, 10, 20])
8.0
```
"""
function median(l::AbstractVector{<:Real})::Float64
    isempty(l) && throw(ArgumentError("median of an empty vector is undefined"))
    sorted = sort(l)
    n = length(sorted)
    mid = div(n + 1, 2)
    return isodd(n) ? sorted[mid] : (sorted[mid] + sorted[mid + 1]) / 2
end
