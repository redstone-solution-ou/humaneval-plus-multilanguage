function isclose(result, expected::Float64)
    result isa Float64 || return false
    isequal(result, expected) && return true
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
end

function check(c, number::Float64, expected::Float64)
    result = truncate_number(number)
    if !isclose(result, expected)
        error("case $c: truncate_number($(repr(number))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
