"""
    closest_integer(value::AbstractString)::BigInt

Return the integer closest to the number that the string `value` represents.
If the number is equidistant from two integers, round it away from zero.

The result is a `BigInt`, because it can be outside the range of `Int64`.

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
    text = strip(value)
    m = match(r"^([+-]?)(\d*)(?:\.(\d*))?(?:[eE]([+-]?\d+))?$", text)
    if m === nothing || (isempty(m.captures[2]) && (m.captures[3] === nothing || isempty(m.captures[3])))
        throw(ArgumentError("not a decimal number: $value"))
    end
    negative = m.captures[1] == "-"
    whole = m.captures[2]
    fraction = m.captures[3] === nothing ? "" : m.captures[3]
    exponent = m.captures[4] === nothing ? 0 : parse(Int, m.captures[4])
    # The number is digits * 10^scale, computed exactly.
    digits = parse(BigInt, "0" * whole * fraction)
    scale = exponent - length(fraction)
    if scale >= 0
        magnitude = digits * big(10)^scale
    else
        divisor = big(10)^(-scale)
        quotient, remainder = divrem(digits, divisor)
        magnitude = 2 * remainder >= divisor ? quotient + 1 : quotient
    end
    return negative ? -magnitude : magnitude
end
