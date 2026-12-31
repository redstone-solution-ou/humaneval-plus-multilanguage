function close_enough(result::Float64, expected::Float64)
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, n, expected)
    result = tri(n)
    if length(result) != length(expected) || !all(close_enough(r, e) for (r, e) in zip(result, expected))
        error("case $c: tri($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
