"""
    count_up_to(n::Int)::Vector{Int}

Return a vector of all the prime numbers that are strictly less than the
non-negative integer `n`, in increasing order.

# Examples
```jldoctest
julia> count_up_to(5)
2-element Vector{Int64}:
 2
 3

julia> count_up_to(11) == [2, 3, 5, 7]
true

julia> count_up_to(0)
Int64[]

julia> count_up_to(20) == [2, 3, 5, 7, 11, 13, 17, 19]
true

julia> count_up_to(1)
Int64[]

julia> count_up_to(18) == [2, 3, 5, 7, 11, 13, 17]
true
```
"""
function count_up_to(n::Int)::Vector{Int}
    limit = n - 1
    limit < 2 && return Int[]
    is_prime = trues(limit)
    is_prime[1] = false
    for i in 2:isqrt(limit)
        if is_prime[i]
            for j in i*i:i:limit
                is_prime[j] = false
            end
        end
    end
    return findall(is_prime)
end
