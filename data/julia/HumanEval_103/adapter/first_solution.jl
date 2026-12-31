"""
    rounded_avg(n::Int, m::Int) -> Union{String,Int}

Compute the average of the integers from `n` through `m` (including `n` and `m`),
where `n` and `m` are positive integers.

Round the average to the nearest integer (a tie rounds to the nearest even integer)
and return its binary representation as a string with the prefix `"0b"`.
If `n` is greater than `m`, return `-1`.

# Examples
```julia-repl
julia> rounded_avg(1, 5)
"0b11"

julia> rounded_avg(7, 5)
-1

julia> rounded_avg(10, 20)
"0b1111"

julia> rounded_avg(20, 33)
"0b11010"
```
"""
function rounded_avg(n::Int, m::Int)::Union{String,Int}
    n > m && return -1
    # The average of consecutive integers is the midpoint of the range.
    # `round` sends ties to the nearest even integer by default.
    average = round(Int, (n + m) / 2)
    return "0b" * string(average, base = 2)
end
