function check(c, strings, prefix, expected)
    result = filter_by_prefix(strings, prefix)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
