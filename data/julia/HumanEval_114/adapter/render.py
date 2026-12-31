def render(case, args, expected) -> str:
    nums = L.vector("Int64", [L.int(int(v)) for v in args[0]])
    return f"check({case}, {nums}, {L.int(int(expected))})"
