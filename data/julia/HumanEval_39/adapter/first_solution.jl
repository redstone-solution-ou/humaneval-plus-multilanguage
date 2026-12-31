const WITNESSES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)

# Deterministic Miller-Rabin test: these witnesses are sufficient for every Int64.
function is_prime(m::Int)::Bool
    m < 2 && return false
    for p in WITNESSES
        m % p == 0 && return m == p
    end
    s = trailing_zeros(m - 1)
    d = (m - 1) >> s
    for a in WITNESSES
        x = powermod(a, d, m)
        (x == 1 || x == m - 1) && continue
        composite = true
        for _ in 1:(s - 1)
            x = Int(mod(widemul(x, x), m))
            if x == m - 1
                composite = false
                break
            end
        end
        composite && return false
    end
    return true
end

"""
    prime_fib(n::Int) -> Int

Return the `n`-th number (counting from 1) that is both a Fibonacci number and prime.

# Examples
```jldoctest
julia> prime_fib(1)
2

julia> prime_fib(2)
3

julia> prime_fib(3)
5

julia> prime_fib(4)
13

julia> prime_fib(5)
89
```
"""
function prime_fib(n::Int)::Int
    n >= 1 || throw(ArgumentError("n must be positive"))
    a, b = 1, 2
    remaining = n
    while true
        if is_prime(a)
            remaining -= 1
            remaining == 0 && return a
        end
        a, b = b, Base.checked_add(a, b)
    end
end
