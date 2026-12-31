"""
    parse_nested_parens(paren_string::AbstractString) -> Vector{Int}

Given a string that holds multiple groups of nested parentheses separated by
spaces, return the deepest level of nesting of each group, in order.

For example, `(()())` has a maximum of two levels of nesting, while `((()))`
has three.

# Examples
```jldoctest
julia> parse_nested_parens("(()()) ((())) () ((())()())")
4-element Vector{Int64}:
 2
 3
 1
 3
```
"""
function parse_nested_parens(paren_string::AbstractString)::Vector{Int}
    error("not implemented")
end
