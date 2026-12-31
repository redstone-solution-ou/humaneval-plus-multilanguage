function check(c, message, expected)
    result = encode(message)
    if !isequal(result, expected)
        error("case $c: encode($(repr(message))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
