def render(case, args, expected) -> str:
    arr = L.vector("Int64", [L.int(x) for x in args[0]])
    return f"check({case}, {arr}, {L.bool(expected)})"
