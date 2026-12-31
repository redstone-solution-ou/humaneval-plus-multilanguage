def render(case, args, expected) -> str:
    n = args[0]
    return "check(" + ", ".join([str(case), L.int(n), L.bigint(expected)]) + ")"
