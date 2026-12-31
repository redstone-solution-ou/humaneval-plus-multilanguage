def render(case, args, expected) -> str:
    n = L.long(args[0])
    items = ", ".join(L.long(x) for x in expected)
    return f"check({L.int(case)}, {n}, new long[] {{{items}}})"
