"""
    fib4(n::Int)::BigInt

Compute the `n`-th element of the Fib4 number sequence.

The Fib4 sequence is similar to the Fibonacci sequence and is defined as follows:

- `fib4(0) = 0`
- `fib4(1) = 0`
- `fib4(2) = 2`
- `fib4(3) = 0`
- `fib4(n) = fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)` for `n >= 4`

The index `n` is non-negative. The function computes the element efficiently and
does not use recursion. The result is a `BigInt`, because the elements quickly
exceed the range of `Int`.

# Examples
```jldoctest
julia> fib4(5)
4

julia> fib4(6)
8

julia> fib4(7)
14
```
"""
function fib4(n::Int)::BigInt
    a, b, c, d = big(0), big(0), big(2), big(0)
    for _ in 1:n
        a, b, c, d = b, c, d, a + b + c + d
    end
    return a
end
