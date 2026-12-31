def render(case, args, expected) -> str:
    decimal = L.cstr(str(int(args[0])))
    return f"test_check({case}, test_int128({decimal}), {L.str(expected)})"
