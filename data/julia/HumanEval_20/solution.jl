"""
    find_closest_elements(numbers::Vector{Float64}) -> Tuple{Float64, Float64}

From a supplied vector of numbers (of length at least two), select and return the two
that are the closest to each other, in order (smaller number, larger number).

If several pairs are equally close, return the pair that comes first when the pairs of
positions `(i, j)` with `i < j` are visited in lexicographic order.

# Examples
```julia-repl
julia> find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
(2.0, 2.2)

julia> find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
(2.0, 2.0)
```
"""
function find_closest_elements(numbers::Vector{Float64})::Tuple{Float64, Float64}
    closest = minmax(numbers[1], numbers[2])
    distance = abs(numbers[1] - numbers[2])
    n = length(numbers)
    for i in 1:n-1, j in i+1:n
        new_distance = abs(numbers[i] - numbers[j])
        if new_distance < distance
            distance = new_distance
            closest = minmax(numbers[i], numbers[j])
        end
    end
    return closest
end
