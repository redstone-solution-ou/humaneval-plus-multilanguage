def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(int(v)) for v in args[0])
    return f"check({case}, new long[] {{{numbers}}}, {L.bool(expected)})"
