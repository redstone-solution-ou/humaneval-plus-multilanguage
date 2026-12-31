function check(c, number, need, remaining, expected)
    result = eat(number, need, remaining)
    if result != expected
        error("case $c: eat($number, $need, $remaining) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
