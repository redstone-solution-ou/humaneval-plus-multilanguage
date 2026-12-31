def render(case, args, expected):
    music_string = L.str(args[0])
    items = ", ".join(L.long(x) for x in expected)
    return f"check({L.int(case)}, {music_string}, listOf<Long>({items}))"
