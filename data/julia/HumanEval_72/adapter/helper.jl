function check(c, q, w, expected)
    result = will_it_fly(q, w)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
