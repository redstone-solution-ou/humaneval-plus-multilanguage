function check(c, n::Int, expected::Vector{BigInt})
    result = f(n)
    if !isequal(result, expected)
        error("case $c: f($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
