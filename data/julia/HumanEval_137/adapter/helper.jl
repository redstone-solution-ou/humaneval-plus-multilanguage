same_value(result, expected::Nothing) = result === nothing
same_value(result, expected::AbstractString) = result isa AbstractString && result == expected
same_value(result, expected::Integer) = result isa Integer && !(result isa Bool) && result == expected
function same_value(result, expected::AbstractFloat)
    result isa AbstractFloat || return false
    isequal(result, expected) && return true
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, a, b, expected)
    result = compare_one(a, b)
    if !same_value(result, expected)
        error("case $c: compare_one($(repr(a)), $(repr(b))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
