"""
    get_max_triples(n::Int)::Int

Given a positive integer `n`, consider the integer vector `a` of length `n` where
`a[i] = i * i - i + 1` for each `i` in `1:n`.

Return the number of triples `(a[i], a[j], a[k])` with `i < j < k` such that
`a[i] + a[j] + a[k]` is a multiple of 3.

# Examples
```julia-repl
julia> get_max_triples(5)
1
```

Here `a = [1, 3, 7, 13, 21]`, and the only valid triple is `(1, 7, 13)`.
"""
function get_max_triples(n::Int)::Int
    # a[i] is divisible by 3 when i % 3 == 2; otherwise a[i] % 3 == 1.
    # A sum is a multiple of 3 only when all three remainders are equal.
    zeros_count = (n + 1) ÷ 3
    ones_count = n - zeros_count
    return binomial(zeros_count, 3) + binomial(ones_count, 3)
end
