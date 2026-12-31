function check(c, n::Int, expected::Tuple{Int,Int})
    result = even_odd_palindrome(n)
    if !isequal(result, expected)
        error("case $c: even_odd_palindrome($(repr(n))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
