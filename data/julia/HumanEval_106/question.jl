"""
    f(n::Int)::Vector{BigInt}

Return a vector of length `n` whose element at index `i` (starting from 1) is
the factorial of `i` if `i` is even, or the sum of the integers from 1 to `i`
otherwise.

The factorial of `i` is the product of the integers from 1 to `i`
(`1 * 2 * ... * i`). The elements are `BigInt`s, because the factorials
quickly exceed the range of `Int`. If `n` is 0, the result is empty.

# Examples
```jldoctest
julia> f(5) == [1, 2, 6, 24, 15]
true
```
"""
function f(n::Int)::Vector{BigInt}
    error("not implemented")
end
