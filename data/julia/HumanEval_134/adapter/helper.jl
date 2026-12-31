function check(c, txt, expected)
    result = check_if_last_char_is_a_letter(txt)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
