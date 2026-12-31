function check(c, n::Int, expected::String)
    result = string_sequence(n)
    if !isequal(result, expected)
        error("case $c: string_sequence($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
