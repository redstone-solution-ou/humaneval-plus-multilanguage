function check(c, lst, expected)
    result = sum_squares(lst)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
