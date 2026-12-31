function check(c, class_name, extensions, expected)
    result = strongest_extension(class_name, extensions)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
