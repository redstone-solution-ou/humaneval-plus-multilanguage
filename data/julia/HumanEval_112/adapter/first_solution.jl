"""
    reverse_delete(s::AbstractString, c::AbstractString) -> Tuple{String,Bool}

Delete every character of `s` that is equal to any character in `c`, then check
whether the resulting string is a palindrome.

A string is called a palindrome if it reads the same backward as forward.

Return a tuple containing the resulting string and `true` or `false` for the check.

# Examples
```jldoctest
julia> reverse_delete("abcde", "ae")
("bcd", false)

julia> reverse_delete("abcdef", "b")
("acdef", false)

julia> reverse_delete("abcdedcba", "ab")
("cdedc", true)
```
"""
function reverse_delete(s::AbstractString, c::AbstractString)::Tuple{String,Bool}
    removed = Set{Char}(c)
    kept = Char[ch for ch in s if !(ch in removed)]
    return (String(kept), kept == reverse(kept))
end
