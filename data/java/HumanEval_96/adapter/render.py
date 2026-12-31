def render(case, args, expected) -> str:
    items = ", ".join(L.long(x) for x in expected)
    return f"check({L.int(case)}, {L.long(args[0])}, new long[]{{{items}}})"
