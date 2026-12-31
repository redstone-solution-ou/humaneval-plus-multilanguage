"""
    is_multiply_prime(a::Int)::Bool

Return `true` if `a` is the product of exactly three prime numbers, and `false`
otherwise. The primes do not have to be distinct.

`a` is less than 100, and it may be zero or negative.

# Examples
```jldoctest
julia> is_multiply_prime(30)  # 30 == 2 * 3 * 5
true
```
"""
function is_multiply_prime(a::Int)::Bool
    a < 2 && return false
    remaining = a
    count = 0
    factor = 2
    while factor * factor <= remaining
        while remaining % factor == 0
            remaining = div(remaining, factor)
            count += 1
        end
        factor += 1
    end
    if remaining > 1
        count += 1
    end
    return count == 3
end
