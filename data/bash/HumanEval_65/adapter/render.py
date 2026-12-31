def render(case, args, expected) -> str:
    x, shift = args
    return " ".join(["check", L.int(case), L.int(x), L.int(shift), L.str(expected)])
