"""
    starts_one_ends(n::Int) -> BigInt

Given a positive integer `n`, return the count of the `n`-digit positive
integers that start or end with 1.

The count is returned as a `BigInt`, since it exceeds the range of `Int` for
large `n`.
"""
function starts_one_ends(n::Int)::BigInt
    n == 1 && return big(1)
    return 18 * big(10)^(n - 2)
end
