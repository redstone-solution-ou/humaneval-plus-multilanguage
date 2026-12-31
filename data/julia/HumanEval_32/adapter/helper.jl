# The value of the polynomial at x: the terms xs[i] * x^(i - 1) are added left
# to right, in doubles, as the reference does.
function residual_at(xs, x::Float64)
    total = 0.0
    for (i, coeff) in enumerate(xs)
        total += Float64(coeff) * x^(i - 1)
    end
    return total
end

function is_root(xs, x::Float64)
    isfinite(x) || return false
    abs(residual_at(xs, x)) <= 1e-4 && return true
    # Otherwise a root must lie within d of x: the sign changes (or the value
    # is 0) between x - d and x + d.
    d = 1e-6 * max(1.0, abs(x))
    below = residual_at(xs, x - d)
    above = residual_at(xs, x + d)
    return (below <= 0 && above >= 0) || (below >= 0 && above <= 0)
end

function check(c, xs, expected)
    result = find_zero(copy(xs))
    if !(result isa Real && is_root(xs, Float64(result)))
        error("case $c: find_zero($xs) returned $(repr(result)), which is not a zero of xs; expected a zero such as $(repr(expected))")
    end
    return nothing
end
