function check(c, n::Int, expected::Int)
    result = fib(n)
    if !isequal(result, expected)
        error("case $c: fib($n) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
