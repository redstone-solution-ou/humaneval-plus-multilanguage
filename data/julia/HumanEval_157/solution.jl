"""
    right_angle_triangle(a::Real, b::Real, c::Real) -> Bool

Given the lengths `a`, `b` and `c` of the three sides of a triangle, return `true` if the
three sides form a right-angled triangle, and `false` otherwise.

A right-angled triangle is a triangle in which one angle is a right angle (90 degrees).
Any of the three sides may be the hypotenuse. The comparison is exact, without a tolerance.

# Examples
```jldoctest
julia> right_angle_triangle(3, 4, 5)
true

julia> right_angle_triangle(1, 2, 3)
false
```
"""
function right_angle_triangle(a::Real, b::Real, c::Real)::Bool
    a2, b2, c2 = a * a, b * b, c * c
    return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2
end
