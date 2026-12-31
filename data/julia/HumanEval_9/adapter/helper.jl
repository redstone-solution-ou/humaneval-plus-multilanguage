function check(c, numbers, expected)
    shown = repr(numbers)
    result = rolling_max(numbers)
    if !(result isa Vector{Int}) || result != expected
        error("case $c: rolling_max($shown) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
