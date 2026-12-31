def render(case, args, expected) -> str:
    (n,) = args
    return f"check({case}, {L.int(n)}, {L.int(expected)})"
