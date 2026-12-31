function check(c, n::Int, expected::Vector{Int})
    result = factorize(n)
    if !isequal(result, expected)
        error("case $c: factorize($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
