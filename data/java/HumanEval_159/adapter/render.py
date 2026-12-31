def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.long(x) for x in expected)
    return (
        f"check({case}, {L.long(number)}, {L.long(need)}, {L.long(remaining)}, "
        f"new long[] {{{items}}})"
    )
