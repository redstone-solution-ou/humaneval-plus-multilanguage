"""
    truncate_number(number::Float64) -> Float64

A positive floating-point number can be decomposed into an integer part (the
largest integer not greater than the number) and a decimal part (the leftover,
always smaller than 1).

Return the decimal part of `number`.

# Examples
```jldoctest
julia> truncate_number(3.5)
0.5
```
"""
function truncate_number(number::Float64)::Float64
    error("not implemented")
end
