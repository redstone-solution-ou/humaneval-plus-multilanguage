"""
    poly(xs, x)

Evaluate the polynomial with coefficients `xs` at the point `x`.

Return `xs[1] + xs[2] * x + xs[3] * x^2 + ... + xs[n] * x^(n - 1)`.
"""
function poly(xs::Vector{Int}, x::Float64)::Float64
    return sum(coeff * x^(i - 1) for (i, coeff) in enumerate(xs); init=0.0)
end

"""
    find_zero(xs)

Find a zero of the polynomial with coefficients `xs`, that is, an `x` such that
`poly(xs, x)` is 0 (up to an absolute error of `1e-4`).

Return only one zero, even if there are many. `xs` always has an even number of
coefficients, and its last coefficient (the one of the highest power) is nonzero,
which guarantees that a zero exists.

# Examples
```jldoctest
julia> round(find_zero([1, 2]); digits=2)  # f(x) = 1 + 2x
-0.5

julia> round(find_zero([-6, 11, -6, 1]); digits=2)  # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
1.0
```
"""
function find_zero(xs::Vector{Int})::Float64
    # Widen the interval until the polynomial changes sign on it.
    lo, hi = -1.0, 1.0
    while poly(xs, lo) * poly(xs, hi) > 0
        lo *= 2
        hi *= 2
    end

    flo, fhi = poly(xs, lo), poly(xs, hi)
    best, fbest = abs(flo) <= abs(fhi) ? (lo, abs(flo)) : (hi, abs(fhi))

    # Bisect down to adjacent floats, and keep the point with the smallest residual.
    mid = (lo + hi) / 2
    while fbest > 0 && lo < mid < hi
        fmid = poly(xs, mid)
        if abs(fmid) < fbest
            best, fbest = mid, abs(fmid)
        end
        if sign(fmid) == sign(flo)
            lo = mid
        else
            hi = mid
        end
        mid = (lo + hi) / 2
    end
    return best
end
