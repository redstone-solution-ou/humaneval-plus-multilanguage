is_lower_key(key) = false
is_lower_key(key::AbstractString) = any(islowercase, key) && !any(isuppercase, key)

is_upper_key(key) = false
is_upper_key(key::AbstractString) = any(isuppercase, key) && !any(islowercase, key)

"""
    check_dict_case(dict::AbstractDict) -> Bool

Return `true` if all keys of `dict` are strings in lower case, or if all keys
are strings in upper case. Return `false` otherwise.

A string is in lower (upper) case if it has at least one letter with case and
all such letters are lower (upper) case. Other characters, such as digits and
underscores, are ignored.

Return `false` if `dict` is empty. The keys can be of any type, and a key that
is not a string makes the result `false`.

# Examples
```jldoctest
julia> check_dict_case(Dict("a" => "apple", "b" => "banana"))
true

julia> check_dict_case(Dict("a" => "apple", "A" => "banana", "B" => "banana"))
false

julia> check_dict_case(Dict("a" => "apple", 8 => "banana"))
false

julia> check_dict_case(Dict("Name" => "John", "Age" => "36", "City" => "Houston"))
false

julia> check_dict_case(Dict("STATE" => "NC", "ZIP" => "12345"))
true
```
"""
function check_dict_case(dict::AbstractDict)::Bool
    isempty(dict) && return false
    return all(is_lower_key, keys(dict)) || all(is_upper_key, keys(dict))
end
