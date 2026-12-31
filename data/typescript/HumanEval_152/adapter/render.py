def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    game, guess = args
    return "check(" + ", ".join([
        L.int(case),
        int_list(game),
        int_list(guess),
        int_list(expected),
    ]) + ")"
