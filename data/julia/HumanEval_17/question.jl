"""
    parse_music(music_string::AbstractString) -> Vector{Int}

Parse a string of musical notes in a special ASCII format, and return a vector
with the number of beats that each note lasts, in order.

The notes are separated by spaces. Here is the legend:

- `"o"`: whole note, lasts four beats
- `"o|"`: half note, lasts two beats
- `".|"`: quarter note, lasts one beat

An empty string has no notes, so the result is an empty vector.

# Examples
```jldoctest
julia> parse_music("o o| .| o| o| .| .| .| .| o o") == [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
true
```
"""
function parse_music(music_string::AbstractString)::Vector{Int}
    error("not implemented")
end
