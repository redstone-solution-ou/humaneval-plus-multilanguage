def render(case, args, expected):
    music_string = L.str(args[0])
    items = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {music_string}, {items}, {len(expected)})"
