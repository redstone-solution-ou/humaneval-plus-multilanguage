function check(c, n, expected)
    result = fibfib(n)
    if !isequal(result, expected)
        error("case $c: fibfib($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
