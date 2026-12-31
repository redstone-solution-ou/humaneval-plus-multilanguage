function check(c, lst1, lst2, expected)
    result = exchange(lst1, lst2)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
