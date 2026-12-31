"""
    eat(number::Int, need::Int, remaining::Int) -> Vector{Int}

You're a hungry rabbit, and you have already eaten a certain number of carrots,
but now you need to eat more carrots to complete the day's meals.

Return a two-element vector `[total, left]`, where `total` is the total number of
carrots eaten after your meals and `left` is the number of carrots left after your
meals. If there are not enough remaining carrots, you eat all the remaining carrots,
but you will still be hungry.

# Arguments
- `number`: the number of carrots that you have already eaten.
- `need`: the number of carrots that you still need to eat.
- `remaining`: the number of carrots that remain in stock.

# Constraints
- `0 <= number <= 1000`
- `0 <= need <= 1000`
- `0 <= remaining <= 1000`

# Examples
```jldoctest
julia> eat(5, 6, 10)
2-element Vector{Int64}:
 11
  4

julia> eat(4, 8, 9)
2-element Vector{Int64}:
 12
  1

julia> eat(1, 10, 10)
2-element Vector{Int64}:
 11
  0

julia> eat(2, 11, 5)
2-element Vector{Int64}:
 7
 0
```
"""
function eat(number::Int, need::Int, remaining::Int)::Vector{Int}
    eaten = min(need, remaining)
    return [number + eaten, remaining - eaten]
end
