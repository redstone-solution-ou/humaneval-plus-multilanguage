def render(case, args, expected):
    def vec(items):
        return L.vector("Int64", [L.int(x) for x in items])

    game, guess = args
    return f"check({case}, {vec(game)}, {vec(guess)}, {vec(expected)})"
