def render(case, args, expected):
    def longs(values):
        return "listOf<Long>(" + ", ".join(L.long(v) for v in values) + ")"

    game, guess = args
    return f"check({case}, {longs(game)}, {longs(guess)}, {longs(expected)})"
