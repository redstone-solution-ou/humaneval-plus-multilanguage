def render(case, args, expected) -> str:
    music_string = L.str(args[0])
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {music_string}, std::vector<std::int64_t>{{{items}}})"
