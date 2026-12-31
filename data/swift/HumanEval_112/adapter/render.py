def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    return (
        f"check({L.int(case)}, {L.str(s)}, {L.str(c)}, "
        f"({L.str(text)}, {L.bool(flag)}))"
    )
