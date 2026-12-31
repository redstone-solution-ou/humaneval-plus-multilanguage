def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    want = L.nil() if expected is None else L.int(expected)
    return f"check({case}, {numbers}, {want})"
