def render(case, args, expected) -> str:
    word = args[0]
    return "check(" + ", ".join([L.int(case), L.str(word), L.str(expected)]) + ")"
