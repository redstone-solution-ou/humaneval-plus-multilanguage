"""
    below_zero(operations::Vector{Int})::Bool

Given a list of deposit and withdrawal `operations` on a bank account that starts
with a zero balance, detect whether the balance of the account falls below zero at
any point. Return `true` if it does, and `false` otherwise.

# Examples
```jldoctest
julia> below_zero([1, 2, 3])
false

julia> below_zero([1, 2, -4, 5])
true
```
"""
function below_zero(operations::Vector{Int})::Bool
    balance = 0
    for operation in operations
        balance += operation
        balance < 0 && return true
    end
    return false
end
