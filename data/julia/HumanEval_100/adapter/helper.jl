function check(c, n::Int, expected::Vector{Int})
    result = make_a_pile(n)
    if !isequal(result, expected)
        error("case $c: make_a_pile($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
