function check(c, interval1, interval2, expected)
    result = intersection(interval1, interval2)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
