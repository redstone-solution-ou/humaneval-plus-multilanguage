function check(c, string, expected)
    result = prime_length(string)
    if result !== expected
        error("case $c: prime_length($(repr(string))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
