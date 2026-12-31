def render(case, args, expected) -> str:
    n = args[0]
    return "check(" + ", ".join([L.int(case), L.int(n), L.bigint(expected)]) + ")"
