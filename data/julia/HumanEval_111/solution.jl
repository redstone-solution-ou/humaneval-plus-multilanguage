"""
    histogram(letters::AbstractString) -> Dict{String,Int}

Given a string of lowercase letters separated by spaces, return a dictionary that
maps the letter with the most repetitions to its number of occurrences. If several
letters share the highest number of occurrences, return all of them. If the string
has no letters, return an empty dictionary.

Each key of the result is a `String` that holds one letter. The text may be
non-ASCII: a letter is a Unicode code point (a `Char`), not a byte or a UTF-16 unit.

# Examples
```julia
histogram("a b c") == Dict("a" => 1, "b" => 1, "c" => 1)
histogram("a b b a") == Dict("a" => 2, "b" => 2)
histogram("a b c a b") == Dict("a" => 2, "b" => 2)
histogram("b b b b a") == Dict("b" => 4)
histogram("") == Dict{String,Int}()
```
"""
function histogram(letters::AbstractString)::Dict{String,Int}
    counts = Dict{String,Int}()
    for part in split(letters, ' '; keepempty=false)
        letter = String(part)
        counts[letter] = get(counts, letter, 0) + 1
    end
    isempty(counts) && return counts
    highest = maximum(values(counts))
    return filter(entry -> entry.second == highest, counts)
end
