same_value(result, expected) = result == expected
same_value(result::Float64, expected::Float64) =
    result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)

function check(c, l, expected)
    result = sort_third(l)
    ok = result isa AbstractVector &&
         length(result) == length(expected) &&
         all(same_value(r, e) for (r, e) in zip(result, expected))
    if !ok
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
