"""
    odd_digits_product(n::Integer) -> BigInt

Return the product of the odd decimal digits of the positive integer `n`.
Return `0` if all digits are even.

`n` can be arbitrarily large, and the result is always a `BigInt`.

# Examples
```jldoctest
julia> odd_digits_product(1)
1

julia> odd_digits_product(4)
0

julia> odd_digits_product(235)
15
```
"""
function odd_digits_product(n::Integer)::BigInt
    odd = filter(isodd, digits(n))
    return isempty(odd) ? big(0) : prod(BigInt, odd)
end
