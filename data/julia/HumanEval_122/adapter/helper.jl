function check(c, arr, k, expected)
    result = add_elements(arr, k)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
