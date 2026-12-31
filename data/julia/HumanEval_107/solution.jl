"""
    even_odd_palindrome(n::Int)::Tuple{Int,Int}

Given a positive integer `n`, return a tuple with the number of even and the number of
odd integer palindromes that fall within the range `1:n` (both ends included).

# Examples

```jldoctest
julia> even_odd_palindrome(3)
(1, 2)
```

The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.

```jldoctest
julia> even_odd_palindrome(12)
(4, 6)
```

The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even, and
six of them are odd.

# Notes

- `1 <= n <= 10^3`
- The returned tuple has the number of even and odd integer palindromes, in that order.
"""
function even_odd_palindrome(n::Int)::Tuple{Int,Int}
    even_count = 0
    odd_count = 0
    for i in 1:n
        ds = digits(i)
        if ds == reverse(ds)
            if iseven(i)
                even_count += 1
            else
                odd_count += 1
            end
        end
    end
    return (even_count, odd_count)
end
