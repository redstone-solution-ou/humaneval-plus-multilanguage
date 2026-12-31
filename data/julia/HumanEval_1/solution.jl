"""
    separate_paren_groups(paren_string::AbstractString) -> Vector{String}

Split a string that contains multiple groups of nested parentheses into its
separate groups, and return them as a vector of strings, in order.

Separate groups are balanced (each open parenthesis is properly closed) and are
not nested within each other. Ignore any spaces in `paren_string`.

# Examples
```jldoctest
julia> separate_paren_groups("( ) (( )) (( )( ))")
3-element Vector{String}:
 "()"
 "(())"
 "(()())"
```
"""
function separate_paren_groups(paren_string::AbstractString)::Vector{String}
    groups = String[]
    current = Char[]
    depth = 0
    for ch in paren_string
        if ch == '('
            depth += 1
            push!(current, ch)
        elseif ch == ')'
            depth -= 1
            push!(current, ch)
            if depth == 0
                push!(groups, String(current))
                empty!(current)
            end
        end
    end
    return groups
end
