"""
    get_positive(l::Vector{Float64}) -> Vector{Float64}

Return only the positive numbers in the vector `l`, in their original order.

# Examples
```jldoctest
julia> get_positive([-1.0, 2.0, -4.0, 5.0, 6.0])
3-element Vector{Float64}:
 2.0
 5.0
 6.0

julia> get_positive([5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0])
7-element Vector{Float64}:
   5.0
   3.0
   2.0
   3.0
   9.0
 123.0
   1.0
```
"""
function get_positive(l::Vector{Float64})::Vector{Float64}
    error("not implemented")
end
