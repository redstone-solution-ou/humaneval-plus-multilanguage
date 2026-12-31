"""
    get_row(lst::Vector{Vector{Int}}, x::Int)::Vector{Tuple{Int,Int}}

You are given two-dimensional data as a vector of rows. It is similar to a
matrix, but unlike in a matrix, each row may contain a different number of
columns.

Find all the occurrences of the integer `x` in `lst`, and return a vector of
tuples `[(r1, c1), (r2, c2), ...]` such that each tuple is a coordinate
`(row, column)`. Rows and columns are both counted from 0 (not from 1, unlike
the indices of Julia arrays).

Sort the coordinates by row in ascending order, and the coordinates of the
same row by column in descending order.

# Examples
```julia
julia> get_row([[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 1, 6], [1, 2, 3, 4, 5, 1]], 1)
5-element Vector{Tuple{Int64, Int64}}:
 (0, 0)
 (1, 4)
 (1, 0)
 (2, 5)
 (2, 0)

julia> get_row(Vector{Int}[], 1)
Tuple{Int64, Int64}[]

julia> get_row([Int[], [1], [1, 2, 3]], 3)
1-element Vector{Tuple{Int64, Int64}}:
 (2, 2)
```
"""
function get_row(lst::Vector{Vector{Int}}, x::Int)::Vector{Tuple{Int,Int}}
    coordinates = Tuple{Int,Int}[]
    for (i, row) in enumerate(lst)
        for j in reverse(eachindex(row))
            if row[j] == x
                push!(coordinates, (i - 1, j - 1))
            end
        end
    end
    return coordinates
end
