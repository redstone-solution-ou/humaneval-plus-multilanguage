"""
    special_factorial(n::Int) -> BigInt

Return the Brazilian factorial of `n`, which is defined as:

    brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!

where `n > 0`.

The result grows very quickly, so it is returned as a `BigInt`.

# Examples
```jldoctest
julia> special_factorial(4)
288
```
"""
function special_factorial(n::Int)::BigInt
    fact = big(1)
    result = big(1)
    for i in 2:n
        fact *= i
        result *= fact
    end
    return result
end
