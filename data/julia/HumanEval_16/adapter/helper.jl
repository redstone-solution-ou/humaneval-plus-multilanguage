function check(c, s, expected)
    result = count_distinct_characters(s)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
