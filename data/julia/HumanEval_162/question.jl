"""
    string_to_md5(text::String) -> Union{String,Nothing}

Return the MD5 hash of the UTF-8 bytes of `text`, as a string of 32 lowercase
hexadecimal digits. If `text` is empty, return `nothing`.

# Examples
```julia
julia> string_to_md5("Hello world")
"3e25960a79dbc69b674cd4ec67a72c62"
```
"""
function string_to_md5(text::String)::Union{String,Nothing}
    error("not implemented")
end
