function check(c, n, expected)
    result = car_race_collision(n)
    if result != expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
