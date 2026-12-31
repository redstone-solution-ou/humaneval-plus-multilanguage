function check(c, s, expected)
    result = vowels_count(s)
    if !isequal(result, expected)
        error("case $c: vowels_count($(repr(s))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
