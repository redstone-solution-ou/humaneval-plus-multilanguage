def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(x) for x in args[0])
    return f"check({L.int(case)}, new double[] {{{numbers}}}, {L.double(expected)})"
