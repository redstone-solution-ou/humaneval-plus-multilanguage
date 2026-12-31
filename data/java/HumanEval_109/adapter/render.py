def render(case, args, expected) -> str:
    arr = ", ".join(L.long(x) for x in args[0])
    return f"check({L.int(case)}, new long[] {{{arr}}}, {L.bool(expected)})"
