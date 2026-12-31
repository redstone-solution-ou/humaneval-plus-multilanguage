def render(case, args, expected) -> str:
    xs = L.vector("Int64", [L.int(value) for value in args[0]])
    return f"check({case}, {xs}, {L.float(expected)})"
