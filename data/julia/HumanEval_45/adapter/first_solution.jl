"""
    triangle_area(a::Real, h::Real) -> Float64

Return the area of a triangle, given the length `a` of a side and the
corresponding height `h`.

# Examples
```jldoctest
julia> triangle_area(5, 3)
7.5
```
"""
function triangle_area(a::Real, h::Real)::Float64
    # Convert first, so that the product of large integers cannot overflow.
    return Float64(a) * Float64(h) / 2
end
