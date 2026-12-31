function check(c, lst, x, expected)
    result = get_row(lst, x)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
