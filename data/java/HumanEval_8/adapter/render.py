def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(x) for x in args[0])
    total, product = expected
    return f"check({L.int(case)}, new long[] {{{numbers}}}, {L.long(total)}, {L.long(product)})"
