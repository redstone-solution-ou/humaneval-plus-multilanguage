def render(case, args, expected) -> str:
    music_string = L.str(args[0])
    items = ", ".join(L.int(x) for x in expected)
    return f"check({case}, {music_string}, &[{items}])"
