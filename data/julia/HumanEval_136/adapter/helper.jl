function check(c, lst, expected)
    result = largest_smallest_integers(lst)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
