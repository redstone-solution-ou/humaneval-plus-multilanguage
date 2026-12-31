def render(case, args, expected):
    s, c = args
    text, flag = expected
    return f"check({case}, {L.str(s)}, {L.str(c)}, ({L.str(text)}, {L.bool(flag)}))"
