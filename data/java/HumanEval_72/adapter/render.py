def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.long(x) for x in q)
    return f"check({L.int(case)}, new long[] {{{items}}}, {L.long(w)}, {L.bool(expected)})"
