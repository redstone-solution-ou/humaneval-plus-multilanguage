def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    result = L.int(int(expected))
    return f"check({L.int(case)}, {n}, {result})"
