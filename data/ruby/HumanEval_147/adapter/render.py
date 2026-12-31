def render(case, args, expected) -> str:
    # A bool is the integer 0 or 1 here, so int() keeps the same value.
    n = L.int(int(args[0]))
    want = L.int(int(expected))
    return f"check({case}, {n}, {want})"
