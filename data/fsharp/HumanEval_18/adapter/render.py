def render(case, args, expected) -> str:
    text, substring = args
    return f"check {case} {L.str(text)} {L.str(substring)} {L.int64(expected)}"
