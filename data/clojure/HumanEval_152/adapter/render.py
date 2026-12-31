def render(case, args, expected) -> str:
    def vec(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    game, guess = args
    return "(check " + " ".join([L.int(case), vec(game), vec(guess), vec(expected)]) + ")"
