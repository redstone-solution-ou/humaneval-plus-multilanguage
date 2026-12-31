function check(c, txt, expected)
    result = split_words(txt)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
