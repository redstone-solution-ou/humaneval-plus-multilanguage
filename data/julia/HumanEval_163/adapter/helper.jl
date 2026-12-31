function check(c, a::Int, b::Int, expected::Vector{Int})
    result = generate_integers(a, b)
    if result != expected
        error("case $c: generate_integers($a, $b) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
