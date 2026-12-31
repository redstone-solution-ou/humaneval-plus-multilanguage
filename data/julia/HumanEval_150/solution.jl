function is_prime(n::Int)::Bool
    n < 2 && return false
    n < 4 && return true
    iseven(n) && return false
    d = 3
    while d <= n ÷ d
        n % d == 0 && return false
        d += 2
    end
    return true
end

"""
    x_or_y(n::Int, x::Int, y::Int)::Int

Return `x` if `n` is a prime number, and `y` otherwise.

# Examples
```jldoctest
julia> x_or_y(7, 34, 12)
34

julia> x_or_y(15, 8, 5)
5
```
"""
function x_or_y(n::Int, x::Int, y::Int)::Int
    return is_prime(n) ? x : y
end
