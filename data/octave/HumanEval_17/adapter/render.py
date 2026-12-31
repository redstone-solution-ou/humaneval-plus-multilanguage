def render(case, args, expected) -> str:
    music_string = L.str(args[0])
    beats = L.row([L.num(x) for x in expected])
    return f"check({case}, {music_string}, {beats})"
