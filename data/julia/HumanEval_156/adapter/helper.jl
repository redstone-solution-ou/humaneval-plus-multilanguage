function check(c, number::Int, expected::String)
    result = int_to_mini_roman(number)
    if result != expected
        error("case $c: int_to_mini_roman($number) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
