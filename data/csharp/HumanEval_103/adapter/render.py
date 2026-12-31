def render(case, args, expected):
    n, m = args
    if isinstance(expected, str):
        exp = L.str(expected)
    else:
        exp = L.long(expected)
    return f"Test.Check({case}, {L.long(n)}, {L.long(m)}, {exp})"
