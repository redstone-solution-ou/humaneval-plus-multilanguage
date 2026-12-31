"""
    is_happy(s::AbstractString) -> Bool

Check whether the string `s` is happy.

A string is happy if its length is at least 3 and every 3 consecutive
characters are distinct.

# Examples
```jldoctest
julia> is_happy("a")
false

julia> is_happy("aa")
false

julia> is_happy("abcd")
true

julia> is_happy("aabb")
false

julia> is_happy("adb")
true

julia> is_happy("xyy")
false
```
"""
function is_happy(s::AbstractString)::Bool
    chars = collect(s)
    length(chars) >= 3 || return false
    return all(1:length(chars)-2) do i
        a, b, c = chars[i], chars[i+1], chars[i+2]
        a != b && b != c && a != c
    end
end
