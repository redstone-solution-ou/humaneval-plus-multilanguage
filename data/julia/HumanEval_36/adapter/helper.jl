function check(c, n, expected)
    result = fizz_buzz(n)
    if !isequal(result, expected)
        error("case $c: fizz_buzz($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
