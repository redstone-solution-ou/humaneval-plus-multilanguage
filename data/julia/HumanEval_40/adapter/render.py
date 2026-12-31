def render(case, args, expected) -> str:
    numbers = L.vector("Int64", [L.int(int(v)) for v in args[0]])
    return f"check({case}, {numbers}, {L.bool(expected)})"
