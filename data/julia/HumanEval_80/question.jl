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
    error("not implemented")
end
