function check(c, strings::Vector{String}, substring::String, expected::Vector{String})
    result = filter_by_substring(strings, substring)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
