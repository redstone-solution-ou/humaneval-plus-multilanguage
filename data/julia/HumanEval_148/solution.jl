"""
    bf(planet1::AbstractString, planet2::AbstractString)::Vector{String}

There are eight planets in our solar system: the closest to the Sun is Mercury,
the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus, Neptune.

Given two planet names `planet1` and `planet2`, return a vector containing all
planets whose orbits are located between the orbit of `planet1` and the orbit of
`planet2` (both excluded), sorted by proximity to the Sun.

Return an empty vector if `planet1` or `planet2` is not a correct planet name.

# Examples
```jldoctest
julia> bf("Jupiter", "Neptune")
2-element Vector{String}:
 "Saturn"
 "Uranus"

julia> bf("Earth", "Mercury")
1-element Vector{String}:
 "Venus"

julia> bf("Mercury", "Uranus")
5-element Vector{String}:
 "Venus"
 "Earth"
 "Mars"
 "Jupiter"
 "Saturn"
```
"""
function bf(planet1::AbstractString, planet2::AbstractString)::Vector{String}
    planets = ["Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune"]
    i = findfirst(==(planet1), planets)
    j = findfirst(==(planet2), planets)
    if i === nothing || j === nothing
        return String[]
    end
    lo, hi = minmax(i, j)
    return planets[lo+1:hi-1]
end
