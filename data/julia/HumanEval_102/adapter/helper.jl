function check(c, x, y, expected)
    result = choose_num(x, y)
    if !isequal(result, expected)
        error("case $c: choose_num($x, $y) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
