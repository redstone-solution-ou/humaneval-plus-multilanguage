# Return `true` if all parentheses in `s` are balanced.
function is_balanced(s::AbstractString)::Bool
    depth = 0
    for ch in s
        depth += ch == '(' ? 1 : -1
        depth < 0 && return false
    end
    return depth == 0
end

"""
    match_parens(parts::Vector{String})::String

You are given a vector of two strings, both of which consist only of open
parentheses `'('` and close parentheses `')'`.
Check whether it is possible to concatenate the two strings in some order so
that the resulting string is good.

A string is good if and only if all of its parentheses are balanced. For
example, the string `"(())()"` is good, while the string `"())"` is not.

Return `"Yes"` if there is a way to make a good string, and `"No"` otherwise.

# Examples
```jldoctest
julia> match_parens(["()(", ")"])
"Yes"

julia> match_parens([")", ")"])
"No"
```
"""
function match_parens(parts::Vector{String})::String
    good = is_balanced(join(parts)) || is_balanced(join(reverse(parts)))
    return good ? "Yes" : "No"
end
