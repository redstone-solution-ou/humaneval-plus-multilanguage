"""
    solution(lst::Vector{Int}) -> Int

Given a non-empty vector of integers, return the sum of all of the odd elements
that are in even positions.

Positions are counted from zero: the first element of `lst` is at position 0
(an even position), the second one is at position 1, and so on.

# Examples
```jldoctest
julia> solution([5, 8, 7, 1])
12

julia> solution([3, 3, 3, 3, 3])
9

julia> solution([30, 13, 24, 321])
0
```
"""
function solution(lst::Vector{Int})::Int
    return sum(x -> isodd(x) ? x : 0, @view(lst[1:2:end]); init=0)
end
