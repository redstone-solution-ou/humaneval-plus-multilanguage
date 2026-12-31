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
    # A subsequence need not be contiguous: a nested one exists exactly when
    # "[[]]" is a subsequence, so two ']' must follow the second '['.
    opened = 0
    closed = 0
    for c in brackets
        if c == '['
            opened += 1
        elseif c == ']' && opened >= 2
            closed += 1
            closed >= 2 && return true
        end
    end
    return false
end
