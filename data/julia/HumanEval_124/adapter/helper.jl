function check(c, date, expected)
    result = valid_date(date)
    if result !== expected
        error("case $c: valid_date($(repr(date))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
