"""
    is_prime(n::Int) -> Bool

Return `true` if the given number `n` is prime, and `false` otherwise.

# Examples
```jldoctest
julia> is_prime(6)
false

julia> is_prime(101)
true

julia> is_prime(11)
true

julia> is_prime(13441)
true

julia> is_prime(61)
true

julia> is_prime(4)
false

julia> is_prime(1)
false
```
"""
function is_prime(n::Int)::Bool
    n < 2 && return false
    n < 4 && return true
    iseven(n) && return false
    for d in 3:2:isqrt(n)
        n % d == 0 && return false
    end
    return true
end
