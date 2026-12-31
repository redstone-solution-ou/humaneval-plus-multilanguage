"""
    even_odd_count(num::Integer) -> Tuple{Int,Int}

Given an integer, return a tuple that has the number of even and odd decimal
digits of `num`, respectively. The sign of `num` is ignored.

`num` can be any `Integer`, including a `BigInt`.

# Examples
```julia
julia> even_odd_count(-12)
(1, 1)

julia> even_odd_count(123)
(1, 2)
```
"""
function even_odd_count(num::Integer)::Tuple{Int,Int}
    # For a negative number, `digits` returns non-positive digits,
    # which have the same parity.
    ds = digits(num)
    evens = count(iseven, ds)
    return (evens, length(ds) - evens)
end
