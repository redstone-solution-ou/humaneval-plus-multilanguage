def render(case, args, expected) -> str:
    numbers = L.vector("Int64", [L.int(x) for x in args[0]])
    want = L.nothing() if expected is None else L.int(expected)
    return f"check({case}, {numbers}, {want})"
