"""
    greatest_common_divisor(a::Int, b::Int) -> Int

Return the greatest common divisor of the two integers `a` and `b`.

# Examples
```jldoctest
julia> greatest_common_divisor(3, 5)
1

julia> greatest_common_divisor(25, 15)
5
```
"""
function greatest_common_divisor(a::Int, b::Int)::Int
    while b != 0
        a, b = b, rem(a, b)
    end
    return abs(a)
end
