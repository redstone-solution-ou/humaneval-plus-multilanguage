def render(case, args, expected) -> str:
    arr = ", ".join(L.long(x) for x in args[0])
    return f"check({case}, new long[] {{{arr}}}, {L.long(expected)})"
