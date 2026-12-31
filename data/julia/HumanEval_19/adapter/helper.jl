function check(c, numbers, expected)
    result = sort_numbers(numbers)
    if !isequal(result, expected)
        error("case $c: sort_numbers($(repr(numbers))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
