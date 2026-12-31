"""
    exchange(lst1::Vector{Int}, lst2::Vector{Int})::String

Determine whether it is possible to exchange elements between `lst1` and `lst2`
so that `lst1` contains only even numbers.

There is no limit on the number of elements exchanged between `lst1` and `lst2`.
Return `"YES"` if some exchange makes every element of `lst1` even, and `"NO"`
otherwise.

You may assume that both input vectors are non-empty.

# Examples
```jldoctest
julia> exchange([1, 2, 3, 4], [1, 2, 3, 4])
"YES"

julia> exchange([1, 2, 3, 4], [1, 5, 3, 4])
"NO"
```
"""
function exchange(lst1::Vector{Int}, lst2::Vector{Int})::String
    # Each odd element of lst1 must be swapped for an even element of lst2.
    return count(isodd, lst1) <= count(iseven, lst2) ? "YES" : "NO"
end
