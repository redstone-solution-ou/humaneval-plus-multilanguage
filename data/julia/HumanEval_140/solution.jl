"""
    fix_spaces(text::AbstractString)::String

Return a copy of `text` in which the spaces are replaced as follows:

- each run of more than 2 consecutive spaces becomes a single `-`;
- every other space becomes an underscore `_`, so a run of 2 spaces becomes `__`.

Only the space character `' '` (U+0020) counts as a space. The text may contain
non-ASCII characters: a character is a Unicode code point (a `Char`), not a byte
or a UTF-16 unit. All the other characters are kept unchanged.

# Examples
```julia-repl
julia> fix_spaces("Example")
"Example"

julia> fix_spaces("Example 1")
"Example_1"

julia> fix_spaces(" Example 2")
"_Example_2"

julia> fix_spaces(" Example   3")
"_Example-3"
```
"""
function fix_spaces(text::AbstractString)::String
    return replace(replace(text, r" {3,}" => "-"), ' ' => '_')
end
