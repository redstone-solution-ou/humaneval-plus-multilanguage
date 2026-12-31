def render(case, args, expected) -> str:
    strings = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    result = L.undef() if expected is None else L.str(expected)
    return f"check({case}, {strings}, {result})"
