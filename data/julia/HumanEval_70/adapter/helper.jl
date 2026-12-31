function check(c, lst::Vector{Int}, expected::Vector{Int})
    input = repr(lst)
    result = strange_sort_list(lst)
    if result != expected
        error("case $c: strange_sort_list($input) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
