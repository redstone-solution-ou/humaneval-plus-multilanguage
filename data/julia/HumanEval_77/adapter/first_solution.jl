"""
    iscube(a::Integer) -> Bool

Return `true` if the integer `a` is the cube of some integer, and `false` otherwise.

The input is always valid. It can be negative, and it can be a `BigInt` that does not
fit in an `Int64`.

# Examples
```jldoctest
julia> iscube(1)
true

julia> iscube(2)
false

julia> iscube(-1)
true

julia> iscube(64)
true

julia> iscube(0)
true

julia> iscube(180)
false
```
"""
function iscube(a::Integer)::Bool
    n = abs(big(a))
    # Binary search for the smallest root with root^3 >= n.
    lo = big(0)
    hi = big(1) << (ndigits(n, base=2) ÷ 3 + 1)
    while lo < hi
        mid = (lo + hi) >> 1
        if mid^3 < n
            lo = mid + 1
        else
            hi = mid
        end
    end
    return lo^3 == n
end
