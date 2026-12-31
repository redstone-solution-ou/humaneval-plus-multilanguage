function check(c, file_name, expected)
    result = file_name_check(file_name)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
