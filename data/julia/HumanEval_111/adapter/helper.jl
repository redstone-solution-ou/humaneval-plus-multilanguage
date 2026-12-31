function check(c, letters, expected)
    result = histogram(letters)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
