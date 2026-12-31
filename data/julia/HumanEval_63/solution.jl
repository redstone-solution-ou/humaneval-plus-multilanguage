"""
    fibfib(n::Int) -> BigInt

Compute the `n`-th element of the FibFib number sequence efficiently.

The FibFib sequence is similar to the Fibonacci sequence and is defined as follows:

- `fibfib(0) == 0`
- `fibfib(1) == 0`
- `fibfib(2) == 1`
- `fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)`

The result is a `BigInt`, because the elements quickly exceed the range of `Int`.

# Examples
```julia-repl
julia> fibfib(1)
0

julia> fibfib(5)
4

julia> fibfib(8)
24
```
"""
function fibfib(n::Int)::BigInt
    a, b, c = big(0), big(0), big(1)
    for _ in 1:n
        a, b, c = b, c, a + b + c
    end
    return a
end
