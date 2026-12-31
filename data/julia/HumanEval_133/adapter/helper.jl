function check(c, lst, expected)
    result = sum_squares(lst)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
