function check(c, values, expected)
    result = filter_integers(values)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
