function check(c, strings::Vector{String}, expected::String)
    result = concatenate(strings)
    if !(result isa String && result == expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
