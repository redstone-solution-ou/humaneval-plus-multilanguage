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
    return Int[max_depth(group) for group in split(paren_string, ' '; keepempty=false)]
end

function max_depth(group::AbstractString)::Int
    depth = 0
    deepest = 0
    for c in group
        if c == '('
            depth += 1
            deepest = max(deepest, depth)
        elseif c == ')'
            depth -= 1
        end
    end
    return deepest
end
