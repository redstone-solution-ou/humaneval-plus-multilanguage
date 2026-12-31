def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(n) for n in args[0]) + "]"
    result = L.null() if expected is None else L.int(expected)
    return f"check({L.int(case)}, {numbers}, {result})"
