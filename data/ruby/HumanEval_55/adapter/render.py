def render(case, args, expected) -> str:
    # int() writes a bool as the integer 0 or 1.
    n = L.int(int(args[0]))
    result = L.int(int(expected))
    return f"check({L.int(case)}, {n}, {result})"
