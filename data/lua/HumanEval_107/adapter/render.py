def render(case, args, expected) -> str:
    n = L.int(args[0])
    values = ", ".join(L.int(v) for v in expected)
    return f"check({case}, {n}, {{{values}}})"
