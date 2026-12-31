def render(case, args, expected) -> str:
    s, chars = args
    text, flag = expected
    return (
        f"check({L.int(case)}, {L.str(s)}, {L.str(chars)}, "
        f"[{L.str(text)}, {L.bool(flag)}])"
    )
