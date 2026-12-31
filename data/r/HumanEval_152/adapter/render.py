def render(case, args, expected) -> str:
    def vec(items):
        if len(items) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    game, guess = args
    return "check(" + ", ".join([L.int(case), vec(game), vec(guess), vec(expected)]) + ")"
