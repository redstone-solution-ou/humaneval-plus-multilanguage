function check(c, game::Vector{Int}, guess::Vector{Int}, expected::Vector{Int})
    result = compare(game, guess)
    if !isequal(result, expected)
        error("case $c: got $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
