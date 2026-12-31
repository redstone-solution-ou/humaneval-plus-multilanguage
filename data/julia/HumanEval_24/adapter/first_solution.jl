"""
    largest_divisor(n::Int) -> Int

For a given number `n` (with `n ≥ 2`), find the largest number that divides `n`
evenly and is smaller than `n`.

# Examples
```jldoctest
julia> largest_divisor(15)
5
```
"""
function largest_divisor(n::Int)::Int
    # The largest proper divisor is n divided by its smallest prime factor.
    for d in 2:isqrt(n)
        n % d == 0 && return n ÷ d
    end
    return 1
end
