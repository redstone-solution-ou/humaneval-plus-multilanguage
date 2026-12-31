def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = L.atom("undefined") if expected is None else L.int(expected)
    return f"check({L.int(case)}, {numbers}, {result})"
