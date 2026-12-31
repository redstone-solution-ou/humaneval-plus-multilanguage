function check(c, s, n, expected)
    result = select_words(s, n)
    if !isequal(result, expected)
        error("case $c: select_words($(repr(s)), $n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
