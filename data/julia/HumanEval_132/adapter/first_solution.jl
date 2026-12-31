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
    # A nested bracket exists exactly when "[[]]" is a subsequence of the input.
    opened = 0
    closed = 0
    for ch in brackets
        if opened < 2
            if ch == '['
                opened += 1
            end
        elseif ch == ']'
            closed += 1
            closed == 2 && return true
        end
    end
    return false
end
