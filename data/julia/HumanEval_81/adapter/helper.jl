function check(c, grades, expected)
    result = numerical_letter_grade(grades)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
