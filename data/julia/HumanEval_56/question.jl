"""
    correct_bracketing(brackets::AbstractString) -> Bool

`brackets` is a string of `'<'` and `'>'` characters.
Return `true` if every opening bracket has a corresponding closing bracket,
and `false` otherwise.

# Examples
```jldoctest
julia> correct_bracketing("<")
false

julia> correct_bracketing("<>")
true

julia> correct_bracketing("<<><>>")
true

julia> correct_bracketing("><<>")
false
```
"""
function correct_bracketing(brackets::AbstractString)::Bool
    error("not implemented")
end
