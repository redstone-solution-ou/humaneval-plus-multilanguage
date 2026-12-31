"""
    sum_product(numbers::Vector{Int}) -> Tuple{Int,Int}

Return a tuple consisting of the sum and the product of all the integers in `numbers`.

The empty sum is equal to 0 and the empty product is equal to 1.

# Examples
```julia-repl
julia> sum_product(Int[])
(0, 1)

julia> sum_product([1, 2, 3, 4])
(10, 24)
```
"""
function sum_product(numbers::Vector{Int})::Tuple{Int,Int}
    return (sum(numbers), prod(numbers))
end
