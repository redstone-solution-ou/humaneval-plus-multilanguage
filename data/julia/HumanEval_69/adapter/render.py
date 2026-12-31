def render(case, args, expected) -> str:
    numbers = L.vector("Int64", [L.int(x) for x in args[0]])
    return f"check({case}, {numbers}, {L.int(expected)})"
