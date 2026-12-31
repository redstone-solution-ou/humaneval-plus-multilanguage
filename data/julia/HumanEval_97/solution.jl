"""
    multiply(a::Int, b::Int) -> Int

Return the product of the unit digits of the integers `a` and `b`.

The unit digit of a negative number is the last digit of its absolute value.
Assume the input is always valid.

# Examples
```julia
julia> multiply(148, 412)
16

julia> multiply(19, 28)
72

julia> multiply(2020, 1851)
0

julia> multiply(14, -15)
20
```
"""
function multiply(a::Int, b::Int)::Int
    return abs(rem(a, 10)) * abs(rem(b, 10))
end
