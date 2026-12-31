"""
    is_nested(brackets::AbstractString) -> Bool

Take a string that contains only square brackets, and return `true` if and only if
there is a valid subsequence of brackets in which at least one bracket is nested.

# Examples
```julia-repl
julia> is_nested("[[]]")
true

julia> is_nested("[]]]]]]][[[[[]")
false

julia> is_nested("[][]")
false

julia> is_nested("[]")
false

julia> is_nested("[[][]]")
true

julia> is_nested("[[]][[")
true
```
"""
function is_nested(brackets::AbstractString)::Bool
    error("not implemented")
end
