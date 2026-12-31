def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    return (
        f"check({case}, {L.str(s)}, {L.str(c)}, "
        f"Pair({L.str(text)}, {L.bool(flag)}))"
    )
