"""
    is_palindrome(s::AbstractString) -> Bool

Test whether the string `s` is a palindrome.
"""
function is_palindrome(s::AbstractString)::Bool
    return s == reverse(s)
end

"""
    make_palindrome(s::AbstractString) -> String

Find the shortest palindrome that begins with the string `s`.

The idea of the algorithm is simple:

- Find the longest suffix of `s` that is a palindrome.
- Append to the end of `s` the reverse of the prefix that comes before the
  palindromic suffix.

# Examples
```jldoctest
julia> make_palindrome("")
""

julia> make_palindrome("cat")
"catac"

julia> make_palindrome("cata")
"catac"
```
"""
function make_palindrome(s::AbstractString)::String
    for i in eachindex(s)
        if is_palindrome(SubString(s, i))
            return s * reverse(s[1:prevind(s, i)])
        end
    end
    return ""
end
