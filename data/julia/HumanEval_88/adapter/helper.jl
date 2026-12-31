function check(c, array, expected)
    result = sort_array(array)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
