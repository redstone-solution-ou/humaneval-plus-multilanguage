function check(c, x::Int, base::Int, expected::String)
    result = change_base(x, base)
    if !isequal(result, expected)
        error("case $c: change_base($x, $base) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
