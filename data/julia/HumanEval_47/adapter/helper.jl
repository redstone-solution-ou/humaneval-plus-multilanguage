function check(c, l, expected)
    result = median(l)
    if !(result isa Real && abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
