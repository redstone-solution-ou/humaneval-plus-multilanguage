def render(case, args, expected):
    music_string = L.str(args[0])
    beats = L.list([L.int64(x) for x in expected])
    return f"check {case} {music_string} {beats}"
