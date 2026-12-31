function check(c, arr, expected)
    result = by_length(arr)
    if !isequal(result, expected)
        error("case $c: by_length returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
