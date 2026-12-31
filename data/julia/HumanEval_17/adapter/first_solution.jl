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
    return Int[note_beats(note) for note in split(music_string)]
end

function note_beats(note::AbstractString)::Int
    note == "o" && return 4
    note == "o|" && return 2
    note == ".|" && return 1
    throw(ArgumentError("unknown note: $(repr(note))"))
end
