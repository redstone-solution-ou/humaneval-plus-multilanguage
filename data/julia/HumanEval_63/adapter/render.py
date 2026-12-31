def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    return f"check({case}, {n}, {L.bigint(int(expected))})"
