"""
    monotonic(xs::AbstractVector{<:Real}) -> Bool

Return `true` if the elements of `xs` are monotonically increasing or decreasing,
and `false` otherwise.

# Examples
```jldoctest
julia> monotonic([1, 2, 4, 20])
true

julia> monotonic([1, 20, 4, 10])
false

julia> monotonic([4, 1, 0, -10])
true
```
"""
function monotonic(xs::AbstractVector{<:Real})::Bool
    return issorted(xs) || issorted(xs; rev=true)
end
