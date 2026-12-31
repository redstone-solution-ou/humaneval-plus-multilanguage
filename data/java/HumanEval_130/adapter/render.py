def render(case, args, expected) -> str:
    items = ", ".join(L.double(x) for x in expected)
    return f"check({case}, {L.long(args[0])}, new double[] {{{items}}})"
