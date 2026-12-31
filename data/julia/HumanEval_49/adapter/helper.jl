function check(c, n::Int, p::Int, expected::Int)
    result = modp(n, p)
    if result != expected
        error("case $c: modp($n, $p) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
