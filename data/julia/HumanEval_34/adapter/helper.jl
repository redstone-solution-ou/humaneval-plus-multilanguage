matches(result, expected) = result == expected

function matches(result::AbstractFloat, expected::AbstractFloat)
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function matches(result::AbstractVector, expected::AbstractVector)
    return length(result) == length(expected) &&
           all(matches(r, e) for (r, e) in zip(result, expected))
end

function check(c, xs, expected)
    result = sorted_unique(xs)
    if !matches(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
