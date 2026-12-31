to_float(x::Real) = Float64(x)
to_float(x::AbstractString) = parse(Float64, replace(x, ',' => '.'))

"""
    compare_one(a, b)

Take two values, each an integer, a floating-point number, or a string
representing a real number, and return the larger one, unchanged and in its
original type. Return `nothing` if the values are equal.

The values are compared as `Float64` numbers.

Note: if a real number is represented as a string, the decimal separator might
be `.` or `,`.

# Examples
```jldoctest
julia> compare_one(1, 2.5)
2.5

julia> compare_one(1, "2,3")
"2,3"

julia> compare_one("5,1", "6")
"6"

julia> compare_one("1", 1) === nothing
true
```
"""
function compare_one(a::Union{Real,AbstractString}, b::Union{Real,AbstractString})::Union{Real,AbstractString,Nothing}
    x = to_float(a)
    y = to_float(b)
    x == y && return nothing
    return x > y ? a : b
end
