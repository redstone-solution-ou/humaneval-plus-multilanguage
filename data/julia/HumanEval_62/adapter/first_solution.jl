"""
    derivative(xs::Vector{Float64})::Vector{Float64}

`xs` holds the coefficients of a polynomial:
`xs[1] + xs[2] * x + xs[3] * x^2 + ...`.

Return the derivative of this polynomial in the same form.
The derivative of a constant polynomial is an empty vector.

# Examples
```jldoctest
julia> derivative([3.0, 1.0, 2.0, 4.0, 5.0])
4-element Vector{Float64}:
  1.0
  4.0
 12.0
 20.0

julia> derivative([1.0, 2.0, 3.0])
2-element Vector{Float64}:
 2.0
 6.0
```
"""
function derivative(xs::Vector{Float64})::Vector{Float64}
    return Float64[(i - 1) * xs[i] for i in 2:length(xs)]
end
