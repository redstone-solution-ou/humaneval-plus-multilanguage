function check(c, string, expected)
    result = strlen(string)
    if !isequal(result, expected)
        error("case $c: strlen($(repr(string))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
