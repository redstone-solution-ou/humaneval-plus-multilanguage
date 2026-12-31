def render(case, args, expected) -> str:
    music_string = L.str(args[0])
    result = L.vector("Int64", [L.int(x) for x in expected])
    return f"check({case}, {music_string}, {result})"
