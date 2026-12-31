function is_prime(n::Int)::Bool
    n < 2 && return false
    n < 4 && return true
    iseven(n) && return false
    d = 3
    while d * d <= n
        n % d == 0 && return false
        d += 2
    end
    return true
end

"""
    intersection(interval1::Tuple{Int,Int}, interval2::Tuple{Int,Int})::String

You are given two intervals, where each interval is a pair of integers.
For example, `interval = (first, last) = (1, 2)`.
The given intervals are closed, which means that the interval `(first, last)`
includes both of its endpoints.
For each given interval, it is assumed that its start is less than or equal to
its end.

Your task is to determine whether the length of the intersection of these two
intervals is a prime number.
For example, the intersection of the intervals `(1, 3)` and `(2, 4)` is `(2, 3)`.
Its length is 1, which is not a prime number.

If the length of the intersection is a prime number, return `"YES"`,
otherwise, return `"NO"`.
If the two intervals don't intersect, return `"NO"`.

# Examples
```jldoctest
julia> intersection((1, 2), (2, 3))
"NO"

julia> intersection((-1, 1), (0, 4))
"NO"

julia> intersection((-3, -1), (-5, 5))
"YES"
```
"""
function intersection(interval1::Tuple{Int,Int}, interval2::Tuple{Int,Int})::String
    lo = max(interval1[1], interval2[1])
    hi = min(interval1[2], interval2[2])
    return is_prime(hi - lo) ? "YES" : "NO"
end
