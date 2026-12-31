def render(case, args, expected):
    nums = ", ".join(L.long(x) for x in args[0])
    return f"check({case}, new long[] {{{nums}}}, {L.long(expected)})"
