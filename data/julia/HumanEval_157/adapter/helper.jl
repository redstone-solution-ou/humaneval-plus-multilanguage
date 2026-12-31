function check(c, side_a, side_b, side_c, expected)
    result = right_angle_triangle(side_a, side_b, side_c)
    if result !== expected
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
