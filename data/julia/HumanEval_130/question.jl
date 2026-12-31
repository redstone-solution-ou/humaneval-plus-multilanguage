"""
    tri(n::Int)::Vector{Float64}

Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians in
the last couple of centuries. However, what people don't know is the Tribonacci sequence.
The Tribonacci sequence is defined by the recurrence:

    tri(1) = 3
    tri(n) = 1 + n / 2, if n is even.
    tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.

For example:

    tri(2) = 1 + (2 / 2) = 2
    tri(4) = 3
    tri(3) = tri(2) + tri(1) + tri(4)
           = 2 + 3 + 3 = 8

You are given a non-negative integer `n`. Return a vector of the first `n + 1` numbers
of the Tribonacci sequence, starting with the number for 0.

# Examples
```julia-repl
julia> tri(3)
4-element Vector{Float64}:
 1.0
 3.0
 2.0
 8.0
```
"""
function tri(n::Int)::Vector{Float64}
    error("not implemented")
end
