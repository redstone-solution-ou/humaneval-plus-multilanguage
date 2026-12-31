def render(case, args, expected) -> str:
    number, need, remaining = args
    total, left = expected
    values = [case, number, need, remaining, total, left]
    return "check(t, " + ", ".join(L.int(v) for v in values) + ")"
