function check(c, s, expected)
    result = anti_shuffle(s)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
