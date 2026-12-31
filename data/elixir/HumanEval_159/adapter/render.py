def render(case, args, expected) -> str:
    number, need, remaining = args
    result = "{" + ", ".join(L.int(v) for v in expected) + "}"
    return "check(" + ", ".join([
        L.int(case),
        L.int(number),
        L.int(need),
        L.int(remaining),
        result,
    ]) + ")"
