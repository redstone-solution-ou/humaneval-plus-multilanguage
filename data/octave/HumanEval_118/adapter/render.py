def render(case, args, expected) -> str:
    word = args[0]
    return "check(" + ", ".join([L.num(case), L.str(word), L.str(expected)]) + ")"
