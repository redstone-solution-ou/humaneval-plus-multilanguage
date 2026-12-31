function check(c, brackets, expected)
    result = correct_bracketing(brackets)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
