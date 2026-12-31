"""
    how_many_times(str::AbstractString, substring::AbstractString) -> Int

Find how many times a given substring can be found in the original string `str`.
Count overlapping cases.

# Examples
```jldoctest
julia> how_many_times("", "a")
0

julia> how_many_times("aaa", "a")
3

julia> how_many_times("aaaa", "aa")
3
```
"""
function how_many_times(str::AbstractString, substring::AbstractString)::Int
    return count(substring, str; overlap=true)
end
