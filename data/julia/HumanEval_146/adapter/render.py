def render(case, args, expected) -> str:
    nums = L.vector("Int64", [L.int(n) for n in args[0]])
    return f"check({case}, {nums}, {L.int(expected)})"
