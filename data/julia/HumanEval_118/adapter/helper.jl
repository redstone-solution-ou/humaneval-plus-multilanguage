function check(c, word, expected)
    result = get_closest_vowel(word)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
