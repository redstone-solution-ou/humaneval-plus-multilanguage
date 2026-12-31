def render(case, args, expected):
    def longs(values):
        return "List[Long](" + ", ".join(L.long(v) for v in values) + ")"

    game, guess = args
    return "check(" + ", ".join([L.int(case), longs(game), longs(guess), longs(expected)]) + ")"
