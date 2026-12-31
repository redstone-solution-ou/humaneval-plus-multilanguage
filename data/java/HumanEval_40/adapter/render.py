def render(case, args, expected) -> str:
    items = ", ".join(L.long(int(x)) for x in args[0])
    return f"check({case}, new long[] {{{items}}}, {L.bool(expected)})"
