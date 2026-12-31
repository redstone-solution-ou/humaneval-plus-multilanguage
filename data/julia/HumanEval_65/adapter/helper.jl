function check(c, x, shift, expected)
    result = circular_shift(x, shift)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
