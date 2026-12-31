"""
    get_odd_collatz(n::BigInt)::Vector{BigInt}

Given a positive integer `n`, return a sorted vector that has the odd numbers in
the Collatz sequence of `n`.

The Collatz conjecture is a conjecture in mathematics that concerns a sequence
defined as follows: start with any positive integer `n`. Then each term is obtained
from the previous term as follows: if the previous term is even, the next term is
one half of the previous term. If the previous term is odd, the next term is 3 times
the previous term plus 1. The conjecture is that no matter what value of `n`, the
sequence will always reach 1.

# Notes
- The Collatz sequence of 1 is `[1]`.
- The returned vector is sorted in increasing order.
- The terms of the sequence can exceed the range of `Int64`.

# Examples
The Collatz sequence for 5 is `[5, 16, 8, 4, 2, 1]`, so the odd numbers are only 1 and 5.

```jldoctest
julia> get_odd_collatz(big(5))
2-element Vector{BigInt}:
 1
 5
```
"""
function get_odd_collatz(n::BigInt)::Vector{BigInt}
    odds = BigInt[1]
    while n > 1
        if isodd(n)
            push!(odds, n)
            n = 3n + 1
        else
            n = n ÷ 2
        end
    end
    return sort!(odds)
end
