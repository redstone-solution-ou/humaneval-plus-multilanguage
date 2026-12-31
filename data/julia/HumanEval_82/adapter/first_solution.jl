"""
    prime_length(string::AbstractString)::Bool

Return `true` if the number of characters in `string` is a prime number, and
`false` otherwise.

# Examples
```julia
prime_length("Hello") == true
prime_length("abcdcba") == true
prime_length("kittens") == true
prime_length("orange") == false
```
"""
function prime_length(string::AbstractString)::Bool
    n = length(string)
    n < 2 && return false
    d = 2
    while d * d <= n
        n % d == 0 && return false
        d += 1
    end
    return true
end
