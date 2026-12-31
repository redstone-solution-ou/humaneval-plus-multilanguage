def render(case, args, expected):
    def vec(values):
        return L.row([L.num(v) for v in values])

    game, guess = args
    return "check(%s, %s, %s, %s)" % (L.num(case), vec(game), vec(guess), vec(expected))
