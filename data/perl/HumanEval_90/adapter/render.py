def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = L.undef() if expected is None else L.int(expected)
    return f"check({case}, {numbers}, {result})"
