"""
    is_palindrome(text::AbstractString) -> Bool

Check whether the given string is a palindrome, that is, whether its characters
read the same forwards and backwards.

# Examples
```jldoctest
julia> is_palindrome("")
true

julia> is_palindrome("aba")
true

julia> is_palindrome("aaaaa")
true

julia> is_palindrome("zbcd")
false
```
"""
function is_palindrome(text::AbstractString)::Bool
    return text == reverse(text)
end
