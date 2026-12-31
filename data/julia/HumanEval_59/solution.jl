"""
    largest_prime_factor(n::Int)::Int

Return the largest prime factor of `n`. Assume `n > 1` and that `n` is not a prime.

# Examples
```jldoctest
julia> largest_prime_factor(13195)
29

julia> largest_prime_factor(2048)
2
```
"""
function largest_prime_factor(n::Int)::Int
    largest = 1
    remaining = n
    factor = 2
    while factor <= remaining ÷ factor
        while remaining % factor == 0
            largest = factor
            remaining ÷= factor
        end
        factor += 1
    end
    # Whatever is left above 1 is a prime no smaller than the factors found so far.
    return remaining > 1 ? remaining : largest
end
