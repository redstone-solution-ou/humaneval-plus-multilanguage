function check(c, n::Int, m::Int, expected::Union{String,Int})
    result = rounded_avg(n, m)
    if !isequal(result, expected)
        error("case $c: rounded_avg($n, $m) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
