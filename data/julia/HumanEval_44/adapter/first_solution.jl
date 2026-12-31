"""
    change_base(x::Int, base::Int)::String

Convert the non-negative integer `x` to the numerical base `base`, and return its
string representation in that base.

`base` is at least 2 and less than 10.

# Examples
```jldoctest
julia> change_base(8, 3)
"22"

julia> change_base(8, 2)
"1000"

julia> change_base(7, 2)
"111"
```
"""
function change_base(x::Int, base::Int)::String
    return string(x; base=base)
end
