function check(c, music_string, expected)
    result = parse_music(music_string)
    if !isequal(result, expected)
        error("case $c: parse_music returned $(repr(result)), expected $(repr(expected))")
    end
    return nothing
end
