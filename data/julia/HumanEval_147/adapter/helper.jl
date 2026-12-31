function check(c, n, expected)
    result = get_max_triples(n)
    if result != expected
        error("case $c: get_max_triples($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
