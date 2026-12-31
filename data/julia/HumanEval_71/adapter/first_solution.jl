"""
    triangle_area(a::Real, b::Real, c::Real) -> Float64

Given the lengths `a`, `b` and `c` of the three sides of a triangle, return the
area of the triangle rounded to 2 decimal places if the three sides form a valid
triangle. Otherwise, return `-1.0`.

Three sides form a valid triangle when the sum of any two sides is greater than
the third side.

# Examples
```jldoctest
julia> triangle_area(3, 4, 5)
6.0

julia> triangle_area(1, 2, 10)
-1.0
```
"""
function triangle_area(a::Real, b::Real, c::Real)::Float64
    if a + b <= c || a + c <= b || b + c <= a
        return -1.0
    end
    # Heron's formula, with s the semi-perimeter
    s = (a + b + c) / 2
    area = sqrt(s * (s - a) * (s - b) * (s - c))
    return round(area; digits=2)
end
