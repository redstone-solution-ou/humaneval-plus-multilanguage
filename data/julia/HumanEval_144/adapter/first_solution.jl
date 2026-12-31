"""
    simplify(x::AbstractString, n::AbstractString)::Bool

Simplify the expression `x * n`, and return `true` if it evaluates to a whole
number and `false` otherwise.

Both `x` and `n` are string representations of a fraction, in the format
`<numerator>/<denominator>`, where both the numerator and the denominator are
positive whole numbers.

You can assume that `x` and `n` are valid fractions, and that they do not have
zero as denominator.

# Examples
```julia-repl
julia> simplify("1/5", "5/1")
true

julia> simplify("1/6", "2/1")
false

julia> simplify("7/10", "10/2")
false
```
"""
function simplify(x::AbstractString, n::AbstractString)::Bool
    # BigInt keeps the products exact for large numerators and denominators.
    x_num, x_den = parse.(BigInt, split(x, '/'))
    n_num, n_den = parse.(BigInt, split(n, '/'))
    return iszero(mod(x_num * n_num, x_den * n_den))
end
