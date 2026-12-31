"""
    fib(n::Int) -> Int

Return the `n`-th Fibonacci number.

# Examples
```jldoctest
julia> fib(10)
55

julia> fib(1)
1

julia> fib(8)
21
```
"""
function fib(n::Int)::Int
    a, b = 0, 1
    for _ in 1:n
        a, b = b, a + b
    end
    return a
end
