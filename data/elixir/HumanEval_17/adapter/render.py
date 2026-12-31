def render(case, args, expected) -> str:
    music_string = L.str(args[0])
    result = "[" + ", ".join(L.int(x) for x in expected) + "]"
    return f"check({L.int(case)}, {music_string}, {result})"
