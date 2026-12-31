function check(c, n, expected)
    result = count_up_to(n)
    if !isequal(result, expected)
        error("case $c: count_up_to($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
