"""
    closest_integer(value::AbstractString)::BigInt

Return the integer closest to the number that the string `value` represents.
If the number is equidistant from two integers, round it away from zero.

The number is read as a `Float64`, and the result is the exact integer value of
the rounded `Float64`. It is a `BigInt`, because it can be outside the range of
`Int64`.

# Examples
```jldoctest
julia> closest_integer("10")
10

julia> closest_integer("15.3")
15
```

# Note
Rounding away from zero means that if the given number is equidistant from two
integers, the one to return is the one that is the farthest from zero. For
example, `closest_integer("14.5")` returns `15` and `closest_integer("-14.5")`
returns `-15`.
"""
function closest_integer(value::AbstractString)::BigInt
    number = parse(Float64, value)
    return BigInt(round(number, RoundNearestTiesAway))
end
