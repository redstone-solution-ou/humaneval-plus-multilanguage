function check(c, numbers, expected)
    result = double_the_difference(numbers)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
