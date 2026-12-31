function check(c, paren_string, expected)
    result = parse_nested_parens(paren_string)
    if !isequal(result, expected)
        error("case $c: parse_nested_parens($(repr(paren_string))) returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
