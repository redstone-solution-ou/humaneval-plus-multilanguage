function check(c, num, expected)
    result = even_odd_count(num)
    if !isequal(result, expected)
        error("case $c: even_odd_count($num) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
