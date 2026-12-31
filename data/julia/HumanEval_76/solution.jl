"""
    is_simple_power(x::BigInt, n::BigInt) -> Bool

Return `true` if the number `x` is a simple power of `n`, and `false` otherwise.

`x` is a simple power of `n` if `n^k == x` for some integer `k >= 0`.
Both numbers can be zero or negative, and they can exceed the range of `Int64`.

# Examples
```jldoctest
julia> is_simple_power(big(1), big(4))
true

julia> is_simple_power(big(2), big(2))
true

julia> is_simple_power(big(8), big(2))
true

julia> is_simple_power(big(3), big(2))
false

julia> is_simple_power(big(3), big(1))
false

julia> is_simple_power(big(5), big(3))
false
```
"""
function is_simple_power(x::BigInt, n::BigInt)::Bool
    # n^0 == 1 for every n
    isone(x) && return true
    # The powers of 0, 1 and -1 do not grow: x can only be n itself here
    abs(n) <= 1 && return x == n
    power = n
    while abs(power) < abs(x)
        power *= n
    end
    return power == x
end
