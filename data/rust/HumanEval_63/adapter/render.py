def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    want = L.i128(int(expected))
    return f"check({case}, {n}, {want})"
