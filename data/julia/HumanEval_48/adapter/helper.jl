function check(c, text, expected)
    result = is_palindrome(text)
    if result !== expected
        error("case $c: is_palindrome($(repr(text))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
