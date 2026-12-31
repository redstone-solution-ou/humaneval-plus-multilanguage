"""
    factorize(n::Int)::Vector{Int}

Return the prime factors of the integer `n`, in order from smallest to largest.

Each factor is listed as many times as it appears in the factorization, so that
`n` is equal to the product of all the returned factors.

# Examples
```jldoctest
julia> factorize(8)
3-element Vector{Int64}:
 2
 2
 2

julia> factorize(25)
2-element Vector{Int64}:
 5
 5

julia> factorize(70)
3-element Vector{Int64}:
 2
 5
 7
```
"""
function factorize(n::Int)::Vector{Int}
    factors = Int[]
    remaining = n
    divisor = 2
    while divisor <= remaining ÷ divisor
        while remaining % divisor == 0
            push!(factors, divisor)
            remaining ÷= divisor
        end
        divisor += divisor == 2 ? 1 : 2
    end
    if remaining > 1
        push!(factors, remaining)
    end
    return factors
end
