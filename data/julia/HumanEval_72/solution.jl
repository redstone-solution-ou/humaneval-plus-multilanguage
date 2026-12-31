"""
    will_it_fly(q::AbstractVector{<:Real}, w::Real) -> Bool

Return `true` if the object `q` will fly, and `false` otherwise.

The object `q` will fly if it is balanced (it is a palindromic vector) and the
sum of its elements is less than or equal to the maximum possible weight `w`.

# Examples
```julia
julia> will_it_fly([1, 2], 5)  # 1+2 is less than the maximum possible weight, but it's unbalanced
false

julia> will_it_fly([3, 2, 3], 1)  # it's balanced, but 3+2+3 is more than the maximum possible weight
false

julia> will_it_fly([3, 2, 3], 9)  # 3+2+3 is less than the maximum possible weight, and it's balanced
true

julia> will_it_fly([3], 5)  # 3 is less than the maximum possible weight, and it's balanced
true
```
"""
function will_it_fly(q::AbstractVector{<:Real}, w::Real)::Bool
    return sum(q) <= w && q == reverse(q)
end
