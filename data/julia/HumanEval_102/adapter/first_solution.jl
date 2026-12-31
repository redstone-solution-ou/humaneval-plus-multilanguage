"""
    choose_num(x::Int, y::Int) -> Int

Take two positive integers `x` and `y` and return the biggest even integer in
the inclusive range `x:y`. If there is no such number, return `-1`.

# Examples
```julia
julia> choose_num(12, 15)
14

julia> choose_num(13, 12)
-1
```
"""
function choose_num(x::Int, y::Int)::Int
    candidate = iseven(y) ? y : y - 1
    return candidate >= x ? candidate : -1
end
