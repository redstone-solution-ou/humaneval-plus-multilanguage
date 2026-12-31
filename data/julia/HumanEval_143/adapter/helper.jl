function check(c, sentence, expected)
    result = words_in_sentence(sentence)
    if !(result isa AbstractString && result == expected)
        error("case $c: words_in_sentence($(repr(sentence))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
