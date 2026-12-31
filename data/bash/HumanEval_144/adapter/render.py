def render(case, args, expected) -> str:
    x, n = args
    return " ".join([
        "check",
        L.int(case),
        "true" if expected else "false",
        L.str(x),
        L.str(n),
    ])
