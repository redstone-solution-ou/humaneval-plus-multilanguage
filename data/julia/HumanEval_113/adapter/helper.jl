function check(c, strings::Vector{String}, expected::Vector{String})
    result = odd_count(strings)
    if !isequal(result, expected)
        error("case $c: odd_count($(repr(strings))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
